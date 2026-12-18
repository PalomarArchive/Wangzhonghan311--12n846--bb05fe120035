module
public import Knot846.Diagram
public import Split
@[expose] public section

/-! Rotation of the five layers conjugates the unsorted specialized matrix.
The wrap scalar is moved past a diagonal change of basis. -/
namespace Knot846.Rotation
open Matrix

theorem rot_bij : Function.Bijective layerNext := by
  apply Finite.injective_iff_bijective.mp
  intro i j h
  have eq := congrArg Fin.val h
  simp only [layerNext] at eq
  exact Fin.ext (by omega)

noncomputable def rot : Equiv.Perm I55 := Equiv.ofBijective layerNext rot_bij

def s (t : K) (j : ℕ) := if j = 4 then t else 1

theorem phase_next (a b : F) (i j : ℕ) (hj : j < 5) :
    phase a b ((j+1)%5) i = phase (a*210) (b*464) j i := by
  have pow_step (c : F) (hc : c ^ 5 = 1) : c^((j+1)%5) = c * c^j := by
    by_cases h : j = 4
    · subst j
      rw [show (4+1)%5 = 0 by decide,pow_zero,← pow_succ',hc]
    · rw [Nat.mod_eq_of_lt (by omega),pow_succ']
  rw [phase,phase,pow_step _ eigen_checks.2.2.1,pow_step _ eigen_checks.2.2.2.1,
    ← mul_assoc a,← mul_assoc b]

theorem within_layer (t : K) (k : I55) (i j : ℕ) (hj : j < 5) :
    s t j * hit ((j+1)%5) i (layerNext k).val (1:K) =
      hit j i k.val (1:K) * s t (k.val/11) := by
  simp only [hit,layerNext,Nat.mod_mod]
  split
  · rename_i h
    rw [ite_eq_left (by omega),show k.val/11=j by omega,mul_one,one_mul]
  · rename_i h
    rw [ite_eq_right (by omega),mul_zero,zero_mul]

theorem between_layers (t v : K) (k : I55) (i j : ℕ) (_hj : j < 5) :
    s t j * hit ((j+1)%5 + 1) i (layerNext k).val (s t ((j+1)%5) * v) =
      hit (j+1) i k.val (s t j * v) * s t (k.val/11) := by
  simp only [hit]
  by_cases h : i < 11 ∧ k.val = 11*((j+1)%5) + i
  · rw [ite_eq_left h,ite_eq_left (by simp only [layerNext]; omega),show k.val/11=(j+1)%5 by omega]
    ring
  · rw [ite_eq_right h,ite_eq_right (by simp only [layerNext]; omega),mul_zero,zero_mul]

theorem conjugation (a b : F) (t : K) :
    diagonal (fun k : I55 => s t (k.val/11)) *
      (diagramMatrix (phase a b) t).submatrix rot rot =
    diagramMatrix (phase (a*210) (b*464)) t *
      diagonal (fun k : I55 => s t (k.val/11)) := by
  ext r k : 1
  have hj : r.val/11 < 5 := by omega
  have eq : (rot r).val/11 = (r.val/11 + 1)%5 := by
    change (r.val + 11)%55/11 = _
    omega
  have eq' : (rot r).val%11 = r.val%11 := by
    change (r.val + 11)%55%11 = _
    omega
  rw [diagonal_mul,mul_diagonal,submatrix_apply]
  simp only [diagramMatrix,of_apply,eq,eq',phase_next a b _ _ hj]
  have w (q : ℕ) : (if q=4 then t else 1) = s t q := rfl
  simp only [w,mul_add,mul_sub,add_mul,sub_mul,show rot k = layerNext k from rfl]
  rw [within_layer _ _ _ _ hj,within_layer _ _ _ _ hj,
      between_layers _ _ _ _ _ hj,between_layers _ _ _ _ _ hj]

theorem det_rot (a b : F) {t : K} (ht : t ≠ 0) :
    (atPoint (a*210) (b*464) t).det = (atPoint a b t).det := by
  have h := congrArg det (conjugation a b t)
  rw [det_mul,det_mul,det_submatrix_equiv_self,det_diagonal,mul_comm] at h
  have hn : (∏ i : I55, s t (i.val/11)) ≠ 0 := by
    apply Finset.prod_ne_zero_iff.mpr
    intro i _
    unfold s
    split
    · exact ht
    · exact one_ne_zero
  have e := mul_right_cancel₀ hn h
  let u := Equiv.ofBijective row row_bijective
  let v := Equiv.ofBijective col col_bijective
  rw [atPoint, atPoint, block_eq, block_eq]
  have perm (A : Sq K 55) : (A.submatrix row col).det =
      ((Equiv.Perm.sign (v.symm.trans u.symm.symm) : ℤ) : K) * A.det :=
    det_reindex u.symm v.symm A
  rw [perm,perm,e]

theorem row_nonzero {d : F} (h : Knot846.Strict.Row d) : NonzeroRow d :=
  ⟨regular_nonzero h.1,regular_nonzero h.2.1,regular_nonzero h.2.2⟩

theorem rotate {d : F} (h : NonzeroRow d) : NonzeroRow (d*210) := by
  obtain ⟨_,_,_,_,ht0,_,_,ht1,_,_⟩ := units
  have hs : (210:F)*464=1 := eigen_checks.2.2.2.2.1
  have hleft := det_rot d 0 ht0
  have hright := det_rot 0 (d*210) ht0
  have hmixed := det_rot d (-3/d) ht1
  rw [zero_mul] at hleft
  rw [zero_mul,mul_assoc d,hs,mul_one] at hright
  have he : (464:F) = 210⁻¹ := by
    exact eq_inv_of_mul_eq_one_right (by rw [mul_comm]; exact hs)
  have e : (-3/d)*464 = -3/(d*210) := by
    rw [he,div_mul_eq_div_div]
    exact (div_eq_mul_inv _ _).symm
  rw [e] at hmixed
  unfold NonzeroRow
  rw [hleft,← hright,hmixed]
  exact h

theorem from_block {n : ℕ} (h : Knot846.Strict.Block n (n+1)) : NonzeroRow n :=
  row_nonzero (h n le_rfl (Nat.lt_succ_self n))

def Band (lo hi : ℕ) : Prop := ∀ j : ℕ, lo ≤ j → j < hi → NonzeroRow j

theorem one {i : ℕ} (h : NonzeroRow i) : Band i (i+1) := by
  intro j a b
  have hji : j = i := by omega
  exact hji.symm ▸ h

theorem join {i j k : ℕ} (l : Band i j) (r : Band j k) : Band i k := by
  intro t ht hu
  by_cases m : t < j
  · exact l t ht m
  · exact r t (by omega) hu

theorem assemble (h₀ : simple 0 0 t0 = true) (h₁ : simple 1 3 t1 = true)
    (hr : regular 0 0 t1 = true) (rows : Band 1 701) : Sufficient := by
  refine ⟨h₀,h₁,hr,?_⟩
  intro d hd
  have hpos : 1 ≤ d.val := Nat.pos_of_ne_zero (fun h => hd (by
    have eq := ZMod.natCast_zmod_val d
    rw [h, Nat.cast_zero] at eq
    exact eq.symm))
  have v := rows d.val hpos (ZMod.val_lt d)
  rw [ZMod.natCast_zmod_val] at v
  exact v
end Knot846.Rotation
