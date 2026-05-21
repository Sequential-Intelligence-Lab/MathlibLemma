import Mathlib

/-- A real sequence with eventually strictly increasing terms and bounded above has a limit. -/
lemma exists_tendsto_of_eventually_strictMono_bdd {u : ℕ → ℝ}
    (hmono : ∀ᶠ n in atTop, u n < u (n+1))
    (hb : ∃ M, ∀ n, u n ≤ M) :
    ∃ x, Tendsto u atTop (𝓝 x) := by
  sorry
