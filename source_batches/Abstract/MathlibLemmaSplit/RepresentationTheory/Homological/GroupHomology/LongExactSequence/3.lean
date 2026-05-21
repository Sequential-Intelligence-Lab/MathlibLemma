import Mathlib

lemma groupHomology.zero_of_isEmpty
    {k G : Type _} [CommRing k] [Group G]
    [IsEmpty G] (M : Rep k G) (n : ℕ) :
    IsEmpty (groupHomology M n) := by
  sorry
