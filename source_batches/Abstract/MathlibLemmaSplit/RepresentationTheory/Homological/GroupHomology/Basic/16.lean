import Mathlib

lemma groupHomology.inhomogeneousChains_X_zero
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).X 0 ≅
      ModuleCat.of k (A) := by
  sorry
