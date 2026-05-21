import Mathlib

lemma groupHomology.groupHomology_additive_in_rep
    {k G : Type*} [CommRing k] [Group G]
    (A B : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (A ⊞ B) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n ⊞
      groupHomology.groupHomology (k:=k) (G:=G) B n := by
  sorry
