import Mathlib

lemma intervalIntegrable_of_le {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c d : ℝ} {f : ℝ → ℝ}
    (h₁ : IntervalIntegrable f μ a b) (h₂ : [a, b] ⊆ [c, d]) :
    IntervalIntegrable f μ c d := by
  sorry
