import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- If a `MulChar` vanishes on a subgroup of finite index, then it is trivial. -/
lemma MulChar.eq_one_of_vanish_on_subgroup
    {G : Type*} [CommGroup G]
    {R' : Type*} [CommRing R']
    (χ : MulChar G R') (H : Subgroup G)
    [Fintype (G ⧸ H)]
    (hH : ∀ h : H, χ h = 0) :
    χ = 1 := by
  sorry
