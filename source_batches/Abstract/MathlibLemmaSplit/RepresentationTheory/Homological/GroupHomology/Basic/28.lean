import Mathlib

lemma groupHomology.groupHomology_of_trivial_G
    {k G : Type*} [CommRing k] [Group G] [Subsingleton G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      (if n = 0 then ModuleCat.of k A else 0) := by
  sorry
