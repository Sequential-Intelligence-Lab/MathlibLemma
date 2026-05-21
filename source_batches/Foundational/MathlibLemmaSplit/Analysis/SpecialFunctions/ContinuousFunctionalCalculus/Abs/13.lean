import Mathlib

lemma CFC.abs_nonpos_iff_eq_zero {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    CFC.abs a ≤ 0 ↔ a = 0 := by
  sorry
