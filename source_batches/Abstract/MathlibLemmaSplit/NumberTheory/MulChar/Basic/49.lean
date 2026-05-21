import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- The map from characters to their kernels is not injective, but equal
    kernels for quadratic characters can force equality under mild hypotheses. -/
lemma MulChar.IsQuadratic.eq_of_ker_eq'
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ ψ : MulChar R R') (hχ : χ.IsQuadratic) (hψ : ψ.IsQuadratic)
    (hker : {a : R | χ a = 0} = {a : R | ψ a = 0}) :
    χ = ψ := by
  sorry
