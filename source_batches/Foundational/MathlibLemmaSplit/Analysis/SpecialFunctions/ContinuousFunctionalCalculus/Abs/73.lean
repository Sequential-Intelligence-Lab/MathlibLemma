import Mathlib

lemma CFC.abs_sup_le
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] [Sup A]
    {a b c : A} (ha : CFC.abs a ≤ c) (hb : CFC.abs b ≤ c) :
    CFC.abs (a ⊔ b) ≤ c := by
  sorry
