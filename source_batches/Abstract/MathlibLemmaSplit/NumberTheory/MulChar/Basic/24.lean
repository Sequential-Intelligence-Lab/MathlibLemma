import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- If `χ` is a character on `R × S`, its restriction to either factor has order dividing
    the order of `χ`. -/
lemma MulChar.orderOf_fst_divides
    {R S : Type*} [CommMonoid R] [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar (R × S) R') :
    orderOf ((MulChar.prod_equiv (R := R) (S := S) (R' := R') χ).1) ∣ orderOf χ := by
  sorry
