import Mathlib

lemma groupHomology.groupHomology_of_dual_rep
    {k G : Type*} [CommRing k] [Group G]
    [IsROrC k]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A.dual n ≅
      (groupHomology.groupHomology (k:=k) (G:=G) A n)ᵐᵒᵖ := by
  sorry
