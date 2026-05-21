import Mathlib

/-- If a sequence of reals tends to a limit and is eventually nonnegative, then so does
its absolute value. -/
lemma tendsto_abs_of_tendsto_nonneg
    {u : ℕ → ℝ} {L : ℝ}
    (hu : Tendsto u atTop (𝓝 L))
    (hpos : ∀ᶠ n in atTop, 0 ≤ u n) :
    Tendsto (fun n => |u n|) atTop (𝓝 |L|) := by
  sorry
