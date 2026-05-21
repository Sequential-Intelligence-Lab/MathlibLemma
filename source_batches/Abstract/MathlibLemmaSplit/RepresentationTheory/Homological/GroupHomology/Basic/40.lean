import Mathlib

lemma groupHomology.groupHomology_of_subgroup
    {k G : Type*} [CommRing k] [Group G]
    (H : Subgroup G) (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=H) (A.restrictSubgroup H) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n := by
  sorry
