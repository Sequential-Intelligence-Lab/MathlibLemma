import Mathlib

theorem Martingale.comp_restrict {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {μ' : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (hμ' : μ' ≪ μ) :
    Martingale f ℱ μ' := by
  sorry
