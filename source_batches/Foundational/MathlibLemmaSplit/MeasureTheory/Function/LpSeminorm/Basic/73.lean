import Mathlib

lemma eLpNorm_le_ofReal {α} [MeasurableSpace α] {μ : Measure α}
    {p : ℝ≥0∞} {f : α → ℝ} {C : ℝ}
    (hC : ∀ᵐ x ∂μ, |f x| ≤ C) :
    eLpNorm f p μ ≤ μ Set.univ ^ p.toReal⁻¹ * ENNReal.ofReal C := by
  sorry
