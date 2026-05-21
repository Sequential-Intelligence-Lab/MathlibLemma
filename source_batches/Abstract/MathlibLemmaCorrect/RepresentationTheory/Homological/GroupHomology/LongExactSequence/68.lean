import Mathlib

lemma groupHomology.differential_comp_zero_left
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    (inhomogeneousChains M).d (n + 1) n ≫
      (inhomogeneousChains M).d n (n - 1) = 0 := by
  sorry
