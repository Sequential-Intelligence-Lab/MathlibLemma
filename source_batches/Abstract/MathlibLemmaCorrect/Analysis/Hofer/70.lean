import Mathlib

/-- A bounded decreasing sequence of reals has a limit and the limit is the infimum
of the range. -/
lemma tendsto_of_antitone_bdd_below_inf
    {u : ℕ → ℝ} (hmono : Antitone u)
    (hb : ∃ m, ∀ n, m ≤ u n) :
    ∃ L, Tendsto u atTop (𝓝 L)
      ∧ L = sInf (Set.range u) := by
  sorry
