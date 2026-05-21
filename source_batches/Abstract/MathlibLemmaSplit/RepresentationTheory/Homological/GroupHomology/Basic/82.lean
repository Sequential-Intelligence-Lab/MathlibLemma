import Mathlib

lemma groupHomology.groupHomology_of_directSum
    {k G : Type*} [CommRing k] [Group G]
    (ι : Type*) (A : ι → Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (DirectSum fun i => A i) n ≅
      DirectSum fun i => groupHomology.groupHomology (k:=k) (G:=G) (A i) n := by
  sorry
