import Mathlib

lemma CFC.abs_mul_self_nonneg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    0 ≤ CFC.abs a * CFC.abs a := by
  sorry
