import Mathlib

lemma groupHomology.boundaries_iso_image
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).boundaries n ≅
      Image ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d n (n-1)) := by
  sorry
