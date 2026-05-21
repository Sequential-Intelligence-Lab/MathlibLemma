import Mathlib

lemma groupHomology.groupHomology_of_op_group
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k Gᵐᵒᵖ) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=Gᵐᵒᵖ) A n ≅
      groupHomology.groupHomology (k:=k) (G:=G) (A.restrict _) n := by
  sorry
