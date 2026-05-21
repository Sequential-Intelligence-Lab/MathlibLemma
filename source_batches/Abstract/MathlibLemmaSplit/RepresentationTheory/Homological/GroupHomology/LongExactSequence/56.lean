import Mathlib

lemma groupHomology.δ_eq_comp_of_cyclesQuot
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl =
      _ := by
  sorry
