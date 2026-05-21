import Mathlib

lemma groupHomology.inhomogeneousChains.d_mono
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Function.Injective fun x =>
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n x := by
  sorry
