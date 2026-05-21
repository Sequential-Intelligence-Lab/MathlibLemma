import Mathlib

theorem Martingale.eq_const_of_predictable_range [SigmaFiniteFiltration μ 𝒢]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f : ℕ → Ω → E} (hf : Martingale f 𝒢 μ)
    (hpred : Adapted 𝒢 fun n => f (n+1)) :
    ∃ c : Ω → E, ∀ n, f n =ᵐ[μ] c := by
  sorry
