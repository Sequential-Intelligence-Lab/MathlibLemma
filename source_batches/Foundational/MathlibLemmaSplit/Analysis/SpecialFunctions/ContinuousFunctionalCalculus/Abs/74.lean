import Mathlib

lemma CFC.abs_inf_le
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] [Inf A]
    {a b c : A} :
    CFC.abs (a ⊓ b) ≤ CFC.abs a ⊓ CFC.abs b := by
  sorry
