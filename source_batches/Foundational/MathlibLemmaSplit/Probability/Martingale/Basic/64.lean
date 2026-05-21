import Mathlib

theorem Supermartingale.integral_antitone_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) :
    Antitone fun n => ∫ ω, f n ω ∂μ := by
  sorry
