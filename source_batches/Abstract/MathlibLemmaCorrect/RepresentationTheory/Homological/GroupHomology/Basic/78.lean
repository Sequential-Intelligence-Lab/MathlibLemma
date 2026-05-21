import Mathlib

lemma groupHomology.groupHomology_iso_quot_cycles_boundaries
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      (groupHomology.cycles (k:=k) (G:=G) A n ⧸
        (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).boundaries n) := by
  sorry
