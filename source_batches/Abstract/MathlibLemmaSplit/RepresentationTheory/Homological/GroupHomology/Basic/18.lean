import Mathlib

lemma groupHomology.inhomogeneousChains_d_zero
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d 1 0 =
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A 0 := by
  sorry
