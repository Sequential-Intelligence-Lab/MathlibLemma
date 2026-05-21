import Mathlib

/-- If a complex differentiable map on a ball is injective and has nonvanishing derivative, then
it is a conformal equivalence onto its image. -/
lemma conformalEquiv_of_injective_and_deriv_ne_zero_on_ball
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hderiv_ne : ∀ z ∈ Metric.ball c R, deriv f z ≠ 0)
    (hinj : Set.InjOn f (Metric.ball c R)) :
    ∃ φ : ConformalEquiv ℂ ℂ, Set.EqOn f φ (Metric.ball c R) := by
  sorry
