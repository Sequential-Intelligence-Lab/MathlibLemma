import Mathlib

lemma CFC.abs_le_iff {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a b : A} :
    CFC.abs a ≤ b ↔ -b ≤ a ∧ a ≤ b := by
  sorry
