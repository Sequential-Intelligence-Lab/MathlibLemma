import Mathlib

lemma Real.integral_rpow_add_rpow_le_add
    {μ : MeasureTheory.Measure α} {p : ℝ} (hp1 : 1 ≤ p)
    {f g : α → ℝ} (hf : Measurable f) (hg : Measurable g)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hg0 : ∀ᵐ x ∂μ, 0 ≤ g x) :
    (∫ x, (f x) ^ p + (g x) ^ p ∂μ) ^ (1 / p) ≤
      ∫ x, f x + g x ∂μ := by
  sorry
