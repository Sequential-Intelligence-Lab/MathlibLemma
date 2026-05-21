import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- The image of a nontrivial quadratic character contains `-1`. -/
lemma MulChar.IsQuadratic.image_neg_one
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [Nontrivial R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) (hχ' : χ ≠ 1) :
    -1 ∈ χ.range := by
  sorry

/-- If a character is trivial on the image of a submonoid hom, it factors through the quotient. -/
noncomputable
def MulChar.factor_through_quotient
    {R : Type*} [CommMonoid R] {S : Type*} [CommMonoid S]
    (f : R →* S) (χ : MulChar S R')
    (h : ∀ r, χ (f r) = 1) :
    MulChar (S ⧸ f.range) R' := by
  classical
  refine
    { toFun := ?_
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry
  · sorry
