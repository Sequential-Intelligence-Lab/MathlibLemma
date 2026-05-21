import Mathlib

/-- If `f : ℝ → ℝ` is continuous and tends to `0` at infinity, then for any `ε > 0`,
`|f x| ≤ ε` for sufficiently large `x`. -/
lemma eventually_abs_le_of_tendsto_zero_atTop
    {f : ℝ → ℝ}
    (hf : Tendsto f atTop (𝓝 0)) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ x in atTop, |f x| ≤ ε := by
  sorry
