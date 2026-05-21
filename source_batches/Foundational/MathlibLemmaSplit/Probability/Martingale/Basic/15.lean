import Mathlib

theorem Martingale.comp_indicator {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E} {s : Set Ω}
    (hf : Martingale f ℱ μ) (hs : ∀ i, MeasurableSet[ℱ i] s) :
    Martingale (fun i ω => s.indicator (f i) ω) ℱ μ := by
  sorry
