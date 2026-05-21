import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- The pullback of a multiplicative character along a surjective monoid hom is determined by
    the original character. -/
lemma MulChar.compMonoidHom_eq_iff
    {R : Type*} [CommMonoid R]
    {S : Type*} [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    {f : R →* S} (hf : Function.Surjective f)
    {χ χ' : MulChar S R'} :
    (MulChar.compMonoidHom χ f ?_) = (MulChar.compMonoidHom χ' f ?_) ↔ χ = χ' := by
  -- placeholder for hf on nonunits
  all_goals sorry
