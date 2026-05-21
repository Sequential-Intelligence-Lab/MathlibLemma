import Mathlib

lemma groupHomology.groupHomology.map_trivial_to_regular
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (Rep.trivial k G k) n ⟶
      groupHomology.groupHomology (k:=k) (G:=G) (Rep.regular k G) n := by
  sorry
