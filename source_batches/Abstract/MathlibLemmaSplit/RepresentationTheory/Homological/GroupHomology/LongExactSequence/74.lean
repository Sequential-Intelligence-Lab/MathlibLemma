import Mathlib

lemma groupHomology.H0_of_exact_sequence
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    groupHomology X.X₂ 0 ≅
      (groupHomology X.X₁ 0 ⟶ groupHomology X.X₃ 0).cokernel := by
  sorry
