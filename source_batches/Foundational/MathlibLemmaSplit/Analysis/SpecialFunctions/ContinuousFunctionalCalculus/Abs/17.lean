import Mathlib

lemma CFC.abs_pos_iff {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a : A} :
    0 < CFC.abs a ↔ a ≠ 0 := by
  sorry
