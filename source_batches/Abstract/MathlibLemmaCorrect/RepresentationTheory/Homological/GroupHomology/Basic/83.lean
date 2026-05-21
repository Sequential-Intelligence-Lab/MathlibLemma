import Mathlib

lemma groupHomology.groupHomology_of_pi
    {k G : Type*} [CommRing k] [Group G]
    (ι : Type*) (A : ι → Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (⨁ i, A i) n ≅
      ⨁ i, groupHomology.groupHomology (k:=k) (G:=G) (A i) n := by
  sorry
