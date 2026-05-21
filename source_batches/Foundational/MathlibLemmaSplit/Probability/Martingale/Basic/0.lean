import Mathlib

theorem Martingale.eq_of_eq_condExp {Ω E ι} [Preorder ι] [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0}
    {f g : ι → Ω → E} (hf : Martingale f ℱ μ)
    (hfg : ∀ i, μ[g i|ℱ i] =ᵐ[μ] f i) : ∀ i, g i =ᵐ[μ] f i := by
  sorry
