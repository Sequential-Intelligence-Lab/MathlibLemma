import Mathlib

lemma Lp.norm_coeFn_le_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    ∀ᵐ x ∂μ, ‖f x‖ ≤ MeasureTheory.enorm f := by
  sorry
