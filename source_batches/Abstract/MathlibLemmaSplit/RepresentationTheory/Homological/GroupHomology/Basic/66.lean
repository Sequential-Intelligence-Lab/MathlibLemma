import Mathlib

lemma groupHomology.groupHomology_of_induced_rep
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (φ : H →* G) (A : Rep k H) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=H) A n ≅
      groupHomology.groupHomology (k:=k) (G:=G) (A.induce φ) n := by
  sorry
