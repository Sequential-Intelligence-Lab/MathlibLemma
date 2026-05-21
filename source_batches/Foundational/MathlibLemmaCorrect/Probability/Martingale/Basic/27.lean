import Mathlib

theorem Martingale.sub_supermartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Supermartingale g ℱ μ) :
    Submartingale (fun i ω => f i ω - g i ω) ℱ μ := by
  sorry
