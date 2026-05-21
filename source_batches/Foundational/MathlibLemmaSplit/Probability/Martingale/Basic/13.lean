import Mathlib

theorem Martingale.sub_martingale_add_predictable {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hg : PredictableProcess ℱ g)
    (hg0 : g 0 = 0) :
    Martingale (fun i ω => f i ω + g i ω) ℱ μ := by
  sorry
