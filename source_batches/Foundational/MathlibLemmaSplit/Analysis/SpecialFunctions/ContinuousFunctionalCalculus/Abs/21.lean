import Mathlib

lemma CFC.abs_eq_self_of_nonneg {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A] [PartialOrder A] [StarOrderedRing A]
    {a : A} (ha : 0 ≤ a) :
    CFC.abs a = a := by
  sorry
