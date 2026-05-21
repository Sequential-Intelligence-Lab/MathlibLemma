import Mathlib

theorem Martingale.condExp_eq_self {Ω E ι} [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFinite μ] {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (i : ι) :
    μ[f i|ℱ i] =ᵐ[μ] f i := by
  sorry
