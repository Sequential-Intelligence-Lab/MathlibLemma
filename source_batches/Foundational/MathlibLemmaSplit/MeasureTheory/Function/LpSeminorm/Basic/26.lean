import Mathlib

lemma MemLp.norm_ae_bound_of_finite {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} [IsFiniteMeasure μ] {p : ℝ≥0∞} {f : α → E} (hf : MemLp f p μ) :
    ∃ C, (0 ≤ C) ∧ ∀ᵐ x ∂μ, ‖f x‖ ≤ C := by
  sorry
