import Mathlib

lemma groupHomology.groupHomologyπ_kernel
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Kernel (groupHomology.groupHomology.π (k:=k) (G:=G) A n) ≅
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).boundaries n := by
  sorry
