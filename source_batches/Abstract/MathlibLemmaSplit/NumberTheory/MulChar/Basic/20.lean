import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- Description of the kernel of the corresponding hom on units. -/
lemma MulChar.ker_toUnitHom
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R') :
    (χ.toUnitHom.ker.map (Subsemiring.valSubsemiring _)).carrier =
      {u : Rˣ | χ u = 1} := by
  sorry
