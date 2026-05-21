import Mathlib

/-- If a complex differentiable map on an annulus preserves distances along each circle centered
at `c`, then it is a rotation around `c`. -/
lemma eqOn_rotation_of_isometry_on_circles
    {f : ℂ → ℂ} {c : ℂ} {r R : ℝ}
    (hr : 0 < r) (hR : r < R)
    (hDiff : DifferentiableOn ℂ f (Metric.annulus c r R))
    (hIsoCircle :
      ∀ ρ ∈ Set.Icc r R,
        IsometryOn f (Metric.sphere c ρ)) :
    ∃ θ : ℝ, ∀ z ∈ Metric.annulus c r R,
      f z = c + Complex.exp (θ * Complex.I) * (z - c) := by
  sorry
