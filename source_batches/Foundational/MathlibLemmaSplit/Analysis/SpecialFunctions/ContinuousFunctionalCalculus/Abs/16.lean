import Mathlib

lemma CFC.abs_le_abs {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a b : A} :
    CFC.abs a ≤ CFC.abs b → a ≤ b ∧ -b ≤ a := by
  sorry
