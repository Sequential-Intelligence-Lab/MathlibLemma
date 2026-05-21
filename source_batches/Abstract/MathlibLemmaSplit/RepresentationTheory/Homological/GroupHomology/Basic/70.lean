import Mathlib

lemma groupHomology.inhomogeneousChains.d_square_zero'
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A (n+1) ≫
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n = 0 := by
  sorry
