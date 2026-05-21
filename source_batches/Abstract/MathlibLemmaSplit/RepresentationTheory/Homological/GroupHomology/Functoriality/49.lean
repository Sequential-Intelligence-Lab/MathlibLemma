import Mathlib

lemma groupHomology.H2_map_quotient_trivialSubgroup
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    groupHomology.map (QuotientGroup.mk' (⊥ : Subgroup G)) (𝟙 _) 2 =
      0 := by
  sorry
