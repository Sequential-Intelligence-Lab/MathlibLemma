import Mathlib

lemma intervalIntegrable_of_integrableOn_Icc {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (h : IntegrableOn f (Icc (min a b) (max a b)) μ) :
    IntervalIntegrable f μ a b := by
  sorry
