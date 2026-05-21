import Mathlib

theorem Submartingale.condExp_sub_nonneg_nat'
    [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) (n : ℕ) :
    0 ≤ᵐ[μ] μ[f (n+1) - f n|𝒢 n] := by
  sorry
