import Mathlib

lemma groupHomology.groupHomology_iso_of_equiv_group
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (e : G ≃ H) (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      groupHomology.groupHomology (k:=k) (G:=H) (A.restrict e) n := by
  sorry
