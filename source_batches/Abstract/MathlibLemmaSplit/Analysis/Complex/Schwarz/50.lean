import Mathlib

/-- If a holomorphic function on an unbounded strip has bounded real part, then its derivative
tends to zero along vertical lines. -/
lemma tendsto_deriv_vertical_strip_of_bounded_re
    {f : ℂ → ℂ} {a b : ℝ}
    (hDiff : Differentiable ℂ f)
    (hStrip : ∀ z : ℂ, a < z.re ∧ z.re < b → True)
    (hBoundRe : ∃ M : ℝ, ∀ z : ℂ, a < z.re → z.re < b → |(f z).re| ≤ M) :
    ∀ x ∈ Ioo a b, Tendsto (fun t : ℝ => deriv f (x + t * Complex.I)) atTop (𝓝 0) := by
  sorry
