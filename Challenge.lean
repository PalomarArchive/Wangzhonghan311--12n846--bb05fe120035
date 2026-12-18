module
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum.Prime

public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.Cyclotomic.Gal
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Algebra.Polynomial.RingDivision
public import Mathlib.RingTheory.Localization.Away.Basic

@[expose] public section

/-!
# A twisted order obstruction for the five-layer presentation of 12n846

All objects below are algebraic. We take the displayed PD code as input.
For each positive copy count the permitted forms and metabolizers exist.
For every such choice a character trivial on the metabolizer yields a nonzero
order of localized first homology, with no norm representative. The order
can use any finite square presentation. The chain identity is a conclusion.

No geometric identification, slicing criterion or concordance theorem is
part of this statement. The proof does not restrict the copy count to 700.
-/

namespace Knot846
open Polynomial Matrix IsCyclotomicExtension
/-- Character values, written additively. -/
instance prime701 : Fact (Nat.Prime 701) := ⟨by norm_num⟩
abbrev F := ZMod 701
/-- Square matrices indexed from zero. -/
abbrev Sq (R : Type) (m : ℕ) := Matrix (Fin m) (Fin m) R
/-- Five layers of eleven generators each. -/
abbrev I55 := Fin 55
/-- The free abelian group on the generators. -/
abbrev Lattice := I55 → ℤ
/-- Planar diagram of twelve oriented crossings, in the order used below. -/
def pd : Array (ℕ × ℕ × ℕ × ℕ) :=
  #[(1,7,2,6),(12,4,13,3),(14,5,15,6),(7,16,8,17),
    (22,10,23,9),(20,12,21,11),(18,13,19,14),(15,24,16,1),
    (2,17,3,18),(4,20,5,19),(10,22,11,21),(8,24,9,23)]

/-- Number of preceding underpasses, read cyclically. -/
def arc (k : ℕ) : ℕ :=
  (pd.filter (fun r => r.1 < k)).size % 12

/-- Triples (w,x,y) encoding the positive-word equations wx = yw. -/
def relators := pd.map (fun (a,b,c,d) =>
  if d = b%24 + 1 then (arc b,arc a,arc c) else (arc b,arc c,arc a))
/-- Select the generator at a layer modulo five. Arc 11 is omitted. -/
def hit {R : Type} [Zero R] (l i k : ℕ) (v : R) : R :=
  if i < 11 ∧ k = 11*(l%5) + i then v else 0
/-- The first eleven relations in each layer, twisted by phases p and wrap factor t. -/
def diagramMatrix {R : Type} [CommRing R] (p : ℕ → ℕ → R) (t : R) : Sq R 55 :=
  .of fun r k =>
    let j := r.val / 11
    let (w,x,y) := relators[r.val%11]?.getD (0,0,0)
    let s := if j = 4 then t else 1
    hit j w k.val 1 - hit j y k.val 1 +
      hit (j+1) x k.val (s * p j w) - hit (j+1) w k.val (s * p j y)
/-- Integral presentation before twisting. -/
def relationMatrix : Sq ℤ 55 := diagramMatrix (fun _ _ => 1) 1
/-- The integral row span of the untwisted matrix. -/
def relations : Submodule ℤ Lattice := Submodule.span ℤ (Set.range relationMatrix.row)
/-- The abelian group on 55 generators with these rows as relations. -/
abbrev Presented := Lattice ⧸ relations
/-- The class of a standard basis vector. -/
def generator (i : I55) : Presented :=
  Submodule.Quotient.mk (Pi.single i (1:ℤ))
/-- Advance one layer, preserving the arc number. -/
def layerNext (i : I55) : I55 := ⟨(i.val + 11) % 55, Nat.mod_lt _ (by decide)⟩
/-- Generator at the indicated layer and arc, zero on the omitted arc. -/
noncomputable def generatorAt (j i : ℕ) : Presented :=
  if h : j*11+i < 55 ∧ i < 11 then generator ⟨j*11+i,h.1⟩ else 0
/-- Direct sum of n copies of the presented abelian group. -/
abbrev GroupN (n : ℕ) := Fin n → Presented
/-- Biadditive pairings on one copy, with values modulo 701. -/
abbrev Linking := Presented →+ Presented →+ F
/-- An additive character of the whole sum. -/
abbrev Character (n : ℕ) := GroupN n →+ F
/-- The 701st cyclotomic field. -/
abbrev E := CyclotomicField 701 ℚ

/-- Its cyclotomic extension structure over the rationals. -/
scoped instance cyc : IsCyclotomicExtension {701} ℚ E := by
  have h := CyclotomicField.isCyclotomicExtension 701 ℚ
  have he : CyclotomicField.algebra 701 ℚ = (inferInstance : Algebra ℚ E) := Subsingleton.elim _ _
  rw [he] at h
  exact h

noncomputable local instance : SMul ℚ E := (inferInstance : Algebra ℚ E).toSMul

/-- A primitive 701st root of unity. -/
noncomputable def ξ : E := zeta 701 ℚ E
/-- The automorphism induced by exponent minus one. -/
noncomputable def conjugate : E ≃ₐ[ℚ] E :=
  (autEquivPow E (cyclotomic.irreducible_rat (show 0 < 701 by decide))).symm (-1)

/-- Conjugation as a ring involution. -/
noncomputable scoped instance complexConj : StarRing E where
  star := conjugate
  star_involutive x := by
    have h : conjugate * conjugate = 1 := by
      unfold conjugate
      rw [← _root_.map_mul,neg_mul_neg,one_mul,_root_.map_one]
    rw [← AlgEquiv.mul_apply,h,AlgEquiv.one_apply]
  star_add x y := _root_.map_add conjugate x y
  star_mul x y := by rw [_root_.map_mul,mul_comm]
/-- Product of the two factors to invert. -/
noncomputable def denom : E[X] := X * (X-1)
/-- The polynomial ring localized away from X(X−1). -/
abbrev Loc := Localization.Away denom
/-- The canonical localization map. -/
noncomputable def toLoc : E[X] →+* Loc := algebraMap E[X] Loc
variable {k : Type} [Field k] [StarRing k]

/-- Coefficient conjugation followed by polynomial reversal. -/
noncomputable def mirror (h : k[X]) := (h.map (starRingEnd k)).reverse
/-- A norm polynomial up to an arbitrary unit of the localized ring. -/
def LocalNorm (a : Loc) : Prop := ∃ h : E[X], Associated (toLoc (h * mirror h)) a
variable {n : ℕ}

/-- The common meridian power or a layer arc in one summand. -/
inductive Letter (n : ℕ) where
  | meridianPower
  | arc (r : Fin n) (level label : ℕ)

/-- A lifted two-letter word, inserting the common generator on wraparound. -/
def side (r : Fin n) (j u v : ℕ) : List (Letter n) :=
  .arc r j u :: ((if j = 4 then [.meridianPower] else []) ++ [.arc r ((j+1)%5) v])

/-- The two sides of a lifted crossing relation. -/
def wordPair (r : Fin n) (i : I55) : List (Letter n) × List (Letter n) :=
  let j := i.val / 11
  let t := relators[i.val%11]?.getD (0,0,0)
  (side r j t.1 t.2.1,side r j t.2.2 t.1)

/-- X for the common letter and the character phase for an arc. -/
noncomputable def weight (χ : Character n) : Letter n → E[X]
  | .meridianPower => X
  | .arc r j i => C (ξ ^ (χ (Pi.single r (generatorAt j i))).val)

/-- Arc coordinate of the basis vector of a letter. -/
noncomputable def delta (k : I55 × Fin n) : Letter n → E[X]
  | .meridianPower => 0
  | .arc r j i => if r = k.2 then hit j i k.1.val 1 else 0

noncomputable section
/-- Index for arcs or relations across all copies. -/
abbrev Idx (n : ℕ) := I55 × Fin n
/-- Degree-one chains, retaining the common coordinate. -/
abbrev Chains (n : ℕ) := Loc × (Idx n → Loc)

/-- Twisted arc weight minus one. -/
def edge (χ : Character n) (k : Idx n) : Loc :=
  toLoc (weight χ (.arc k.2 (k.1.val/11) (k.1.val%11))) - 1

/-- First boundary, extended linearly from the generator weights minus one. -/
def dOne (χ : Character n) : Chains n →ₗ[Loc] Loc where
  toFun x := x.1 * toLoc (X-1) + ∑ k, x.2 k * edge χ k
  map_add' x y := by simp only [Prod.fst_add,Prod.snd_add,Pi.add_apply,add_mul,
      Finset.sum_add_distrib]; ring
  map_smul' c x := by
    simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, RingHom.id_apply,
      smul_eq_mul,mul_add,Finset.mul_sum,mul_assoc]

/-- Basis chain of a letter, zero for an omitted arc. -/
def basisLetter (a : Letter n) : Chains n :=
  (Letter.casesOn (motive := fun _ => Loc) a 1 (fun _ _ _ => 0), fun k => toLoc (delta k a))
/-- Prefix-weighted Fox derivative of a positive word. -/
def fullDerivative (χ : Character n) : List (Letter n) → Chains n
  | [] => 0
  | a :: w => basisLetter a + toLoc (weight χ a) • fullDerivative χ w
/-- Second boundary on one relation. -/
def dTwoRow (χ : Character n) (k : Idx n) : Chains n :=
  fullDerivative χ (wordPair k.2 k.1).1 - fullDerivative χ (wordPair k.2 k.1).2
/-- Kernel of the first boundary. -/
abbrev Cycles (χ : Character n) := LinearMap.ker (dOne χ)
variable {R I J : Type} [CommRing R] [Fintype I] [Fintype J]
  [DecidableEq I] [DecidableEq J]
/-- Row presentation, with the image of right matrix multiplication as relations. -/
abbrev Coker (A : Matrix I I R) := (I → R) ⧸ LinearMap.range A.vecMulLinear

end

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

/-- The two displayed boundaries compose to zero on each relation. -/
theorem chain_identity {m : ℕ} (χ : Character m) (k : Idx m) :
    dOne χ (dTwoRow χ k) = 0 := by sorry

/-- Admissible data exist at each copy count. -/
theorem admissible_exists (m : ℕ) :
    ∃ (τ : Presented →+ Presented) (B : Linking) (M : AddSubgroup (GroupN m)), Admissible τ B M := by sorry

/-- For every positive copy count, each admissible choice admits an
annihilating character with nonzero order and no norm representative. -/
theorem order_obstruction (m : ℕ) (hm : 0 < m) (τ : Presented →+ Presented)
    (B : Linking) (M : AddSubgroup (GroupN m)) (ha : Admissible τ B M) :
    ∃ χ : Character m, (∀ x ∈ M, χ x = 0) ∧
      (∃ p, RepresentsOrder χ p ∧ p ≠ 0) ∧ (∀ p, RepresentsOrder χ p → ¬ LocalNorm p) := by sorry

end Knot846
