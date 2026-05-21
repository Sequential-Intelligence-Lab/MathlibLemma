import Mathlib

/-- A sequence of reals whose absolute value is eventually decreasing and tends to 0 is
summable if the alternating series test applies. -/
lemma Summable_of_alternating_monotone_tendsto_zero
    (u : ℕ → ℝ)
    (hdecr : ∀ᶠ n in atTop, |u (n+1)| ≤ |u n|)
    (h0 : Tendsto u atTop (𝓝 0)) :
    Summable (fun n => (-1 : ℝ)^n * u n) := by
  sorry
