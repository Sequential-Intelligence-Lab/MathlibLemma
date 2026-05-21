import Mathlib

lemma groupHomology.δ_strict_mono_of_middle_vanishing
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ)
    (hmid : groupHomology X.X₂ (n + 1) = 0) :
    Function.Injective (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
