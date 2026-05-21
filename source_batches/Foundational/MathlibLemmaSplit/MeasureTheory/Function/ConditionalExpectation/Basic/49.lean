import Mathlib

lemma condExp_norm_sq_le_norm_sq {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    ∫ x, ‖μ[f|m] x‖^2 ∂μ ≤ ∫ x, ‖f x‖^2 ∂μ := by
  sorry
