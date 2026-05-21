import Mathlib

lemma CFC.abs_monotone
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    {a b : A} (h : a ≤ b) :
    CFC.abs a ≤ CFC.abs b := by
  sorry
