import Mathlib

lemma CFC.abs_mul_star_self_nonneg
    {A} [Ring A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    0 ≤ star a * a := by
  sorry