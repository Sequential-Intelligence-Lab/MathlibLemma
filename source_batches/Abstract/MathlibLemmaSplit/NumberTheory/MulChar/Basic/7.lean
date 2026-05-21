import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- The restriction of a `MulChar` to a subsemiring is injective as a function from `MulChar R R'`
    to `MulChar S R'`, provided the inclusion is surjective. -/
lemma MulChar.restrict_injective
    {R : Type*} [CommMonoidWithZero R]
    {S : Subsemiring R}
    {R' : Type*} [CommMonoidWithZero R']
    (hS : Function.Surjective (fun s : S => (s : R))) :
    Function.Injective (MulChar.restrict S (R' := R')) := by
  sorry
