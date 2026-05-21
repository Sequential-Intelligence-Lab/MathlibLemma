import Mathlib

-- 12. Functoriality: `chainsFunctor` and `functor`

lemma groupHomology.chainsFunctor_map_id
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    (groupHomology.chainsFunctor k G).map (𝟙 A) = 𝟙 _ := by
  sorry
