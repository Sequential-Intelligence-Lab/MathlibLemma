import Mathlib

lemma groupHomology.groupHomology_commutes_inverseLimit
    {k G : Type*} [CommRing k] [Group G]
    (F : ℕᵒᵖ ⥤ Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (limit F) n ≅
      limit (F ⋙ (groupHomology.groupHomology (k:=k) (G:=G) · n)) := by
  sorry
