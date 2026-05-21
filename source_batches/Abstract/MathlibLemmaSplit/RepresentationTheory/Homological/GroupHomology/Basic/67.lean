import Mathlib

lemma groupHomology.groupHomology_of_restricted_rep
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (φ : H →* G) (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=H) (A.restrict φ) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n := by
  sorry
