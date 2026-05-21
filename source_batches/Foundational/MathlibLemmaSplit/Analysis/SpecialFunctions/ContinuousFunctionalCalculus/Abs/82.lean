import Mathlib

lemma CFC.abs_le_of_le_of_nonneg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    {a b : A} (h1 : a ≤ b) (h2 : 0 ≤ b) :
    CFC.abs a ≤ b := by
  sorry
