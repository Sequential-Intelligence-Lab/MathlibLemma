import Mathlib

theorem Martingale.inf_martingale_real {Ω ι} [Preorder ι]
    [SigmaFinite μ] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ) :
    Supermartingale (fun i ω => min (f i ω) (g i ω)) ℱ μ := by
  sorry
