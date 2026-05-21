import Mathlib

universe u

-- 87. `coindResAdjunction` identifies Hom-sets as modules over the center of k[G].
lemma coindResAdjunction_center_module
    {k G : Type u} [CommRing k] [Group G]
    (S : Subgroup G)
    (A : Rep k S) (B : Rep k G) :
    True := by
  sorry