import Mathlib

lemma groupHomology.cycles_iso_kernel
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.cycles (k:=k) (G:=G) A n ≅
      Kernel ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d (n+1) n) := by
  sorry
