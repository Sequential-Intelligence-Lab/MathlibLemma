import Mathlib

theorem Martingale.sub_martingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ) :
    Martingale (fun i ω => f i ω - g i ω) ℱ μ := by
  sorry
