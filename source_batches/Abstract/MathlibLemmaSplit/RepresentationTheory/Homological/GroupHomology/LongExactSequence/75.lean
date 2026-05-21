import Mathlib

lemma groupHomology.H1_of_exact_sequence
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    groupHomology X.X₂ 1 ≅
      (groupHomology X.X₁ 1 ⟶ groupHomology X.X₃ 1).kernel := by
  sorry
