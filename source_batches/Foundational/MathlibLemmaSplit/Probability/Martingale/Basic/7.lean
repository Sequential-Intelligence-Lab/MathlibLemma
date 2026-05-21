import Mathlib

theorem Martingale.ae_eq_of_setIntegral_eq {Ω E ι} [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] [SigmaFinite μ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0}
    {f g : ι → Ω → E} (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ)
    (h0 : f = g 0)
    (hset : ∀ i j, i ≤ j →
      ∀ s, MeasurableSet[ℱ i] s →
        ∫ ω in s, f j ω ∂μ = ∫ ω in s, g j ω ∂μ) :
    f = g := by
  sorry
