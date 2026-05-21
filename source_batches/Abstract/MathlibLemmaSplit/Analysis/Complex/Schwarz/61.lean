import Mathlib

/-- A bounded holomorphic function on a strip that tends to zero along one boundary component
is uniquely determined and satisfies an exponential decay estimate. -/
lemma norm_le_C_mul_exp_decay_on_strip
    {f : ℂ → ℂ} {a b : ℝ}
    (hDiff : Differentiable ℂ f)
    (hBound : ∃ M : ℝ, ∀ z : ℂ, a < z.re → z.re < b → ‖f z‖ ≤ M)
    (hZeroBoundary : ∀ t : ℝ, Tendsto (fun x : ℝ => f (a + x * Complex.I)) atTop (𝓝 0)) :
    ∃ C λ : ℝ, 0 < λ ∧
      ∀ z : ℂ, a < z.re → z.re < b → ‖f z‖ ≤ C * Real.exp (-λ * (z.re - a)) := by
  sorry
