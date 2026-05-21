import Mathlib

theorem Martingale.condExp_sub_eq_zero_nat'
    [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ) (n : ℕ) :
    μ[f (n+1) - f n|𝒢 n] =ᵐ[μ] 0 := by
  sorry
