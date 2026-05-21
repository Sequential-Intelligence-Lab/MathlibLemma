import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A multiplicative character on a ring of characteristic `p` is `p`-torsion
    when the codomain is torsion-free additive. -/
lemma MulChar.pow_char_eq_one_of_torsionFree
    {R : Type*} [CommSemiring R] [CharZero R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar R R') (p : ℕ) [hp : Fact p.Prime] [CharP R p] :
    χ ^ p = 1 := by
  sorry
