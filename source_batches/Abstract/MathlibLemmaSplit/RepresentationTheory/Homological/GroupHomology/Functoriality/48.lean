import Mathlib

-- 11. H2-level analogues (e.g. fragments of Lyndon–Hochschild–Serre)

lemma groupHomology.H2_map_inclusion_trivialSubgroup
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    groupHomology.map (SubsemiringClass.subtype _) (𝟙 _) 2 =
      0 := by
  sorry
