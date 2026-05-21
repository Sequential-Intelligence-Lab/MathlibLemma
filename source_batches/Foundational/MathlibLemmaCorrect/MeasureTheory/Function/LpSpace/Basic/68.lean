import Mathlib

lemma Lp.norm_le_of_ae_le'
    {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)]
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : MeasureTheory.Lp E p μ}
    (h : ∀ᵐ x ∂μ, ‖f x‖ ≤ ‖g x‖) :
    ‖f‖ ≤ ‖g‖ := by
  sorry
