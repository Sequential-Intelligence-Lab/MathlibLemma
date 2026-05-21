import Mathlib

lemma groupHomology.groupHomology_add_truncation
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (m n : ℕ) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).truncateAbove (m+n) ≅
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).truncateAbove m := by
  sorry
