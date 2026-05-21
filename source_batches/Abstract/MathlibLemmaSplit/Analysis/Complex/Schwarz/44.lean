import Mathlib

/-- If a holomorphic function on a disk has constant argument on a radius, then it is either
constant or its image lies on a line. -/
lemma image_radius_subset_line_of_arg_const
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ} {θ : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hArg : ∀ r ∈ Icc (0 : ℝ) R, Arg (f (c + r * Complex.exp (θ * Complex.I))) =
      Arg (f c)) :
    (∃ z w ∈ Metric.ball c R, f z ≠ f w) →
    ∃ a b : ℂ, ∀ z ∈ Metric.ball c R, f z = a * z + b := by
  sorry
