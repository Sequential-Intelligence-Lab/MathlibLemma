import Mathlib

lemma intervalIntegrable_iff_integrableOn_uIcc {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ} :
    IntervalIntegrable f μ a b ↔ IntegrableOn f [[a, b]] μ := by
  sorry
