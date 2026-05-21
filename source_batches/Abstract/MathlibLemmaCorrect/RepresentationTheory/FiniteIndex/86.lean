import Mathlib

-- 87. `coindResAdjunction` identifies Hom-sets as modules over the center of k[G].
lemma coindResAdjunction_center_module
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    (A : Rep k S) (B : Rep k G) :
    ((Rep.coindResAdjunction k S).homEquiv A B).toLinearMap =
      ((Rep.coindResAdjunction k S).homEquiv A B).toLinearMap.restrictScalars
        (Algebra.center k) := by
  sorry
