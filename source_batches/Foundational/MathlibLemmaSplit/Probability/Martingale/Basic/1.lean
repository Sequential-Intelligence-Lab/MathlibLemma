import Mathlib

theorem Martingale.eq_of_submartingale_supermartingale {Ω E ι} [Preorder ι] [PartialOrder E]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hsub : Submartingale f ℱ μ) (hsup : Supermartingale f ℱ μ) :
    Martingale f ℱ μ := by
  sorry
