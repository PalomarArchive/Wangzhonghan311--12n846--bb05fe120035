module
public import Knot846.Data
@[expose] public section
namespace Knot846.Strict

def Row (d : F) : Prop :=
  regular d 0 t0 = true ∧ regular 0 d t0 = true ∧ regular d (-3 / d) t1 = true

def Block (lo hi : ℕ) : Prop := ∀ j : ℕ, lo ≤ j → j < hi → Row (j : F)

theorem one {i : ℕ} (h : Row (i : F)) : Block i (i+1) := by
  intro j a b
  have hji : j = i := by omega
  exact hji.symm ▸ h

theorem join {i j k : ℕ} (l : Block i j) (r : Block j k) : Block i k := by
  intro t ht hu
  by_cases m : t < j
  · exact l t ht m
  · exact r t (by omega) hu

theorem assemble (h₀ : simple 0 0 t0 = true) (h₁ : simple 1 3 t1 = true)
    (hr : regular 0 0 t1 = true) (rows : Block 1 701) : Arithmetic := by
  refine ⟨h₀,h₁,hr,?_⟩
  intro d hd
  have hpos : 1 ≤ d.val := Nat.pos_of_ne_zero (fun h => hd (by
    have eq := ZMod.natCast_zmod_val d
    rw [h, Nat.cast_zero] at eq
    exact eq.symm))
  have v := rows d.val hpos (ZMod.val_lt d)
  rw [ZMod.natCast_zmod_val] at v
  exact v
end Knot846.Strict
