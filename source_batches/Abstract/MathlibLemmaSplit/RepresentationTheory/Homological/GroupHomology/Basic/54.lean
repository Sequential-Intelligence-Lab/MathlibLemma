import Mathlib

lemma groupHomology.groupHomologyIso_of_isoRep
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (e : A ≅ B) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      groupHomology.groupHomology (k:=k) (G:=G) B n := by
  sorry
