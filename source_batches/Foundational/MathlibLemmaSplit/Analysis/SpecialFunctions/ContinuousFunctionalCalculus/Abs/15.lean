import Mathlib

lemma CFC.le_abs_iff {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a b : A} :
    a ≤ CFC.abs b ↔ a ≤ b ∧ a ≤ -b := by
  sorry
