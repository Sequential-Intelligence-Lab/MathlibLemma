import Mathlib

lemma Real.integral_mean_inequality_pow
    {μ : MeasureTheory.Measure ℝ} {p : ℝ} (hp1 : 1 ≤ p)
    {f : ℝ → ℝ} (hf : Measurable f)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hprob : μ Set.univ = 1) :
    (∫ x, f x ∂μ) ^ p ≤ ∫ x, (f x) ^ p ∂μ := by
  sorry
