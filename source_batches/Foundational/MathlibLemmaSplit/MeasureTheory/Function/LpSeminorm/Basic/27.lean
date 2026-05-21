import Mathlib

lemma MemLp.enorm_ae_bound_of_finite {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} [IsFiniteMeasure μ] {p : ℝ≥0∞} {f : α → E} (hf : MemLp f p μ) :
    ∃ C : ℝ≥0∞, C < ∞ ∧ ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C := by
  sorry
