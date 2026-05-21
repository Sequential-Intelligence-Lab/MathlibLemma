import Mathlib

/-- If a complex differentiable function on a convex open set has derivative bounded by `L`, then
it is `L`-Lipschitz on that set. -/
lemma lipschitzOnWith_of_deriv_bound_on_convex
    {f : ℂ → ℂ} {U : Set ℂ} (hUopen : IsOpen U) (hUconv : Convex ℝ U)
    (hDiff : DifferentiableOn ℂ f U) {L : ℝ}
    (hbound : ∀ z ∈ U, ‖deriv f z‖ ≤ L) :
    LipschitzOnWith L f U := by
  sorry
