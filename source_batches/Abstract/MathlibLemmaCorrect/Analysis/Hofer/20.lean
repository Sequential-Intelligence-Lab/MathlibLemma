import Mathlib

/-- If a real sequence is eventually nondecreasing and bounded above, then it has a limit. -/
lemma exists_tendsto_of_eventually_mono_bdd {u : ℕ → ℝ}
    (hmono : ∀ᶠ n in atTop, u n ≤ u (n+1))
    (hb : ∃ M, ∀ n, u n ≤ M) :
    ∃ x, Tendsto u atTop (𝓝 x) := by
  sorry
