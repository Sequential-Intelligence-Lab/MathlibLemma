import Mathlib

lemma Lp.integral_zero_of_norm_zero
    {α E : Type*} {m : MeasurableSpace α} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {p : ℝ≥0∞} {μ : Measure α}
    (f : MeasureTheory.Lp E p μ)
    (hf : ‖f‖ = 0) :
    ∫ x, f x ∂μ = 0 := by
  sorry
