import Mathlib

lemma CFC.abs_antitone_neg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    {a b : A} (h : a ≤ b) :
    CFC.abs (-b) ≤ CFC.abs (-a) := by
  sorry
