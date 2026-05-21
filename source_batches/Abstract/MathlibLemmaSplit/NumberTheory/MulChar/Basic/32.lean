import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A nontrivial multiplicative character on a finite field is nontrivial on the prime field. -/
lemma MulChar.ne_one_on_primeField
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar K R') (hχ : χ ≠ 1) :
    ∃ a : (ZMod (ringChar K)), χ (algebraMap _ K a) ≠ 1 := by
  sorry
