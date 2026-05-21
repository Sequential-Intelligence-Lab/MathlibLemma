import Mathlib

lemma groupHomology.shift_dimension_vanish
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) {n m : ℕ} (h : n < m)
    (hM : ∀ p ≥ m, IsEmpty (inhomogeneousChains M).X p) :
    groupHomology M n = 0 := by
  sorry
