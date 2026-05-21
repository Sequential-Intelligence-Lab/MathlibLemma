import Mathlib

lemma condExp_norm_sq_integrable {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    Integrable (fun x ↦ ‖μ[f|m] x‖^2) μ := by
  sorry
