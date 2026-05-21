import Mathlib

theorem Submartingale.zero_le_of_predictable_range [Preorder ℝ]
    [SigmaFiniteFiltration μ 𝒢]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    (hpred : Adapted 𝒢 fun n => f (n+1)) :
    ∀ n, f 0 ≤ᵐ[μ] f n := by
  sorry
