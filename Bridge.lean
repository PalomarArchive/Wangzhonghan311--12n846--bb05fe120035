module

public import Knot846

@[expose] public section

namespace Knot846
open Polynomial Matrix

variable {n : ℕ}

/-- A cyclic shift on generators, a symmetric nondegenerate invariant form,
and a stable subgroup equal to its orthogonal complement for the sum form. -/
def Admissible (τ : Presented →+ Presented) (B : Linking) (M : AddSubgroup (GroupN n)) : Prop :=
  (∀ i, τ (generator i) = generator (layerNext i)) ∧
  (∀ x y, B x y = B y x) ∧ (∀ x, (∀ y, B x y = 0) → x = 0) ∧
  (∀ x y, B (τ x) (τ y) = B x y) ∧ (∀ x ∈ M, (fun i => τ (x i)) ∈ M) ∧
  (∀ x, x ∈ M ↔ ∀ y ∈ M, ∑ i, B (x i) (y i) = 0)

/-- A square presentation of cycles modulo the second boundary, with
determinant associated to p. The chain identity is required as evidence. -/
def RepresentsOrder (χ : Character n) (p : Loc) : Prop :=
  ∃ h : ∀ k, dOne χ (dTwoRow χ k) = 0,
    let b : Idx n → Cycles χ := fun k => ⟨dTwoRow χ k, LinearMap.mem_ker.mpr (h k)⟩
    ∃ (I : Type) (_ : Fintype I) (_ : DecidableEq I) (A : Matrix I I Loc),
      Nonempty (((Cycles χ) ⧸ Submodule.span Loc (Set.range b)) ≃ₗ[Loc] Coker A) ∧
        Associated A.det p

theorem sum_expansion {I D : Type} [Fintype I] [DecidableEq I] [AddCommGroup D]
    (v : I → D) : ∑ i, Pi.single i (v i) = v := by
  ext j
  simp [Finset.sum_apply,Pi.single_apply]

theorem presented_ext {D : Type} [AddCommGroup D] (f g : Presented →+ D)
    (h : ∀ i, f (generator i) = g (generator i)) : f = g := by
  ext x
  obtain ⟨v,rfl⟩ := Submodule.Quotient.mk_surjective relations x
  have hv : (Submodule.Quotient.mk v : Presented) = ∑ i, v i • generator i := by
    change relations.mkQ v = _
    conv_lhs => rw [← sum_expansion v]
    rw [map_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [show Pi.single i (v i) = v i • (Pi.single i 1 : Lattice) by
      ext j; simp [Pi.single_apply],map_zsmul]
    rfl
  rw [hv,map_sum,map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_zsmul,map_zsmul,h]


noncomputable def canonicalShift : Presented →+ Presented :=
  AddMonoidHom.mk' shift (by
    intro x y
    rw [shift, shift, shift, map_add coord, ← map_add coord.symm]
    simp [eigenStep, mul_add])

theorem chain_identity {m : ℕ} (χ : Character m) (k : Idx m) :
    dOne χ (dTwoRow χ k) = 0 := boundary_squared χ k

theorem admissible_exists (m : ℕ) :
    ∃ (τ : Presented →+ Presented) (B : Linking) (M : AddSubgroup (GroupN m)), Admissible τ B M := by
  obtain ⟨B, ⟨hs, hd, hi⟩, M, hm, hM⟩ := not_vacuous m
  exact ⟨canonicalShift, B, M, shift_gen, hs, hd, hi, hm, hM⟩

theorem presentation_equiv (χ : Character n) (p : Loc) :
    RepresentsOrder χ p ↔ IsOrder χ p := by
  constructor
  · rintro ⟨_, I, fi, de, A, ⟨e⟩, h⟩
    exact IsOrder.ofPresentation A e h
  · rintro ⟨A, e, h⟩
    exact ⟨boundary_squared χ, _, _, _, A, ⟨e⟩, h⟩

theorem bridge (cert : Sufficient) (m : ℕ) (hm : 0 < m) (τ : Presented →+ Presented)
    (B : Linking) (M : AddSubgroup (GroupN m)) (ha : Admissible τ B M) :
    ∃ χ : Character m, (∀ x ∈ M, χ x = 0) ∧
      (∃ p, RepresentsOrder χ p ∧ p ≠ 0) ∧ (∀ p, RepresentsOrder χ p → ¬ LocalNorm p) := by
  obtain ⟨hg, hs, hd, hi, hM, hmet⟩ := ha
  have he : τ = canonicalShift := presented_ext _ _ fun i => (hg i).trans (shift_gen i).symm
  subst τ
  obtain ⟨χ, hc, ⟨p, hp, hn⟩, hall⟩ :=
    bad_order_of_arithmetic cert hm B ⟨hs,hd,hi⟩ M hM hmet
  exact ⟨χ, hc, ⟨p, (presentation_equiv χ p).mpr hp, hn⟩,
    fun q hq => hall q ((presentation_equiv χ q).mp hq)⟩

end Knot846
