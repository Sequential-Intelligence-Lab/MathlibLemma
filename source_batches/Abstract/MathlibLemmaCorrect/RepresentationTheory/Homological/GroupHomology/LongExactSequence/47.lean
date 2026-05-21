import Mathlib

lemma groupHomology.δ_isIso_of_strictExact_middle
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (n : ℕ)
    (hmid0 : groupHomology X.X₂ (n + 1) = 0)
    (hmid1 : groupHomology X.X₂ n = 0) :
    IsIso (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
