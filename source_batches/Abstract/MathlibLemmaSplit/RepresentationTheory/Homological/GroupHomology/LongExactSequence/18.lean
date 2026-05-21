import Mathlib

lemma groupHomology.δ_of_isIso_middle
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) [IsIso (groupHomology.map (MonoidHom.id G) X.X₂ n)] :
    IsIso (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
