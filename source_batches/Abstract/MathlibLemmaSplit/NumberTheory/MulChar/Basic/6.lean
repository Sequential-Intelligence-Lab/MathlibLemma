import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A nontrivial `MulChar` on a finite domain takes at least two distinct nonzero values. -/
lemma MulChar.exists_two_distinct_nonzero_values
    {R : Type*} [CommMonoidWithZero R] [Fintype R]
    {R' : Type*} [IntegralDomain R'] (χ : MulChar R R')
    (hχ : χ ≠ 1) :
    ∃ a b : R, a ≠ b ∧ χ a ≠ 0 ∧ χ b ≠ 0 ∧ χ a ≠ χ b := by
  sorry

/-- Lifting a `MulChar` along an injective monoid hom. -/
noncomputable
def MulChar.compMonoidHom
    {R : Type*} [CommMonoid R]
    {S : Type*} [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar S R') (f : R →* S)
    (hf : ∀ a, ¬ IsUnit (f a) → ¬ IsUnit a) :
    MulChar R R' := by
  classical
  refine
    { toFun := fun a => χ (f a)
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry

/-- Restriction of a `MulChar` to a submonoid. -/
noncomputable
def MulChar.restrict
    {R : Type*} [CommMonoidWithZero R]
    (S : Subsemiring R)
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    MulChar S R' := by
  classical
  refine
    { toFun := fun s => χ s
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry
