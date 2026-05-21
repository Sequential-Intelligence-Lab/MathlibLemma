import Mathlib

theorem Submartingale.integral_monotone_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) :
    Monotone fun n => ∫ ω, f n ω ∂μ := by
  sorry
