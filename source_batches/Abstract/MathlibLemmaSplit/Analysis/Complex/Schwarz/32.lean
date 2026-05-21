import Mathlib

/-- If a holomorphic map on the unit disk is bounded and vanishes at an accumulation point, then
it is identically zero. -/
lemma eqOn_zero_of_vanishes_at_accumulation
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hBound : ∃ M : ℝ, ∀ z ∈ Metric.ball 0 1, ‖f z‖ ≤ M)
    {z₀ : ℂ} (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hacc : IsClosed {z | f z = 0})
    (hinf : {z | f z = 0}.Infinite) :
    Set.EqOn f (fun _ => 0) (Metric.ball 0 1) := by
  sorry
