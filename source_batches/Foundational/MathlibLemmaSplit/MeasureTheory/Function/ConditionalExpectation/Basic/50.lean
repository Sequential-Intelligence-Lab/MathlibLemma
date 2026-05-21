import Mathlib

lemma condExp_L2_isometry_on_subspace {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    (∫ x, ‖μ[f|m] x - f x‖^2 ∂μ) =
      (∫ x, ‖f x‖^2 ∂μ) - (∫ x, ‖μ[f|m] x‖^2 ∂μ) := by
  sorry
