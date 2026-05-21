import Mathlib

lemma CFC.abs_le_abs_add_abs {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a b : A) :
    CFC.abs a ≤ CFC.abs (a + b) + CFC.abs b := by
  sorry
