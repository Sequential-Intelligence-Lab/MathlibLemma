import Mathlib

lemma CFC.abs_ge_self {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    a ≤ CFC.abs a := by
  sorry
