import Mathlib

/-- If a complex differentiable map has bounded imaginary part on an unbounded region of `ℂ`,
then either the derivative tends to zero at infinity or the map is affine with pure imaginary
slope. -/
lemma derivative_atInfinity_or_affine_of_bounded_im
    {f : ℂ → ℂ}
    (hDiff : Differentiable ℂ f)
    (hBound : ∃ M : ℝ, ∀ z : ℂ, |(f z).im| ≤ M) :
    (Tendsto (fun z : ℂ => deriv f z) Filter.atTop (𝓝 0)) ∨
      ∃ b : ℂ, ∃ α : ℝ, (∀ z : ℂ, f z = α * Complex.I * z + b) := by
  sorry
