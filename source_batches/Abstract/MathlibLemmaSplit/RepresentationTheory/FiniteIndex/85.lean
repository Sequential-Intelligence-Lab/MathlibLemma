import Mathlib

-- 86. `resIndAdjunction` identifies Hom-sets as modules over the center of k[G].
lemma resIndAdjunction_center_module
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    (A : Rep k S) (B : Rep k G) :
    ((Rep.resIndAdjunction k S).homEquiv A B).toLinearMap =
      ((Rep.resIndAdjunction k S).homEquiv A B).toLinearMap.restrictScalars
        (Algebra.center k) := by
  sorry
