import Mathlib

lemma lintegral_upcrossings_le_iSup_lintegral_upcrossingsBefore
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {a b : ℝ} {f : ℕ → Ω → ℝ} :
    ∫⁻ ω, upcrossings a b f ω ∂μ ≤
      ⨆ N, ∫⁻ ω, (upcrossingsBefore a b f N ω : ℝ≥0∞) ∂μ := by
  sorry
