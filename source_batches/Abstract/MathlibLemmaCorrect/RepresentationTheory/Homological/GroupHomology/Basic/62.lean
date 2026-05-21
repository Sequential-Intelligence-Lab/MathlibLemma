import Mathlib

lemma groupHomology.groupHomology_commutes_directLimit
    {k G : Type*} [CommRing k] [Group G]
    (F : ℕ ⥤ Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (colimit F) n ≅
      colimit (F ⋙ (groupHomology.groupHomology (k:=k) (G:=G) · n)) := by
  sorry
