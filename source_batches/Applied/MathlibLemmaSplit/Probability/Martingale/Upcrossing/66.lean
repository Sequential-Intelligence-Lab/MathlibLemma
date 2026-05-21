import Mathlib

lemma ofReal_mul_lintegral_upcrossings_le
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {a b : ℝ} (hab : a < b)
    {f : ℕ → Ω → ℝ} :
    ENNReal.ofReal (b - a) * ∫⁻ ω, upcrossings a b f ω ∂μ
      ≤ ⨆ N, ENNReal.ofReal (b - a) *
          ∫⁻ ω, (upcrossingsBefore a b f N ω : ℝ≥0∞) ∂μ := by
  sorry
