import Mathlib

lemma groupHomology.inhomogeneousChains.d_surj_of_nontrivial
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) [Nontrivial G] (n : ℕ) :
    Function.Surjective fun x =>
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n x := by
  sorry
