import Mathlib

lemma eLpNormEssSup_le_ofReal {α} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℝ} {C : ℝ} (hC : ∀ᵐ x ∂μ, |f x| ≤ C) :
    eLpNormEssSup f μ ≤ ENNReal.ofReal C := by
  sorry
