import Mathlib

lemma groupHomology.map_iso_of_repIso
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (e : A ≅ B) (n : ℕ) :
    groupHomology A n ≅ groupHomology B n := by
  sorry
