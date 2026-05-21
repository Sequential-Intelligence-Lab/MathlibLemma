import Mathlib

-- 5. Interaction with direct sums

lemma groupHomology.chainsFunctor_preservesDirectSum
    {k G ι : Type*} [CommRing k] [Group G]
    (A : ι → Rep k G) :
    ((groupHomology.chainsFunctor k G).obj (⨁ i, A i)) ≅
      ⨁ i, (groupHomology.chainsFunctor k G).obj (A i) := by
  sorry
