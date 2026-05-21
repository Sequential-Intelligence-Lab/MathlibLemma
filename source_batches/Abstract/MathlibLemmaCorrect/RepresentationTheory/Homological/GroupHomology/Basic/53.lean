import Mathlib

lemma groupHomology.groupHomology_of_abbrev_complex
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (C : ChainComplex (ModuleCat k) ℕ)
    (e : C ≅ groupHomology.inhomogeneousChains (k:=k) (G:=G) A)
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅ C.homology n := by
  sorry
