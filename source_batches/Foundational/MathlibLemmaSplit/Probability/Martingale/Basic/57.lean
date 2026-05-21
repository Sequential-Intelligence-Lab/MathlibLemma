import Mathlib

theorem Supermartingale.le_zero_of_predictable_range [Preorder ℝ]
    [SigmaFiniteFiltration μ 𝒢]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ)
    (hpred : Adapted 𝒢 fun n => f (n+1)) :
    ∀ n, f n ≤ᵐ[μ] f 0 := by
  sorry
