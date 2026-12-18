module

public import Bridge
public import FullTable

@[expose] public section
namespace Knot846
open Polynomial Matrix

theorem no_order_data (n : ℕ) (hn : 0 < n) : ¬ HasOrderData n := by
  rintro ⟨B,hb,M,hs,hm,h⟩
  obtain ⟨χ,hχ,_,hbad⟩ := bad_order_of_arithmetic arithmetic_checked hn B hb M hs hm
  obtain ⟨p,hp,hN⟩ := h χ hχ
  exact hbad p hp hN

/-- For every positive copy count, each admissible choice admits an
annihilating character with nonzero order and no norm representative. -/
theorem order_obstruction (m : ℕ) (hm : 0 < m) (τ : Presented →+ Presented)
    (B : Linking) (M : AddSubgroup (GroupN m)) (ha : Admissible τ B M) :
    ∃ χ : Character m, (∀ x ∈ M, χ x = 0) ∧
      (∃ p, RepresentsOrder χ p ∧ p ≠ 0) ∧ (∀ p, RepresentsOrder χ p → ¬ LocalNorm p) :=
  bridge arithmetic_checked m hm τ B M ha

end Knot846
