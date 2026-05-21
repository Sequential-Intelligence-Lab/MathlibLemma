import Mathlib

lemma groupHomology.groupHomologyIso_of_reindex
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A).reindex
        (RelIso.totalLexNatIso)).homology n := by
  sorry
