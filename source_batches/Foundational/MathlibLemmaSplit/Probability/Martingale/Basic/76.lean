import Mathlib

theorem Martingale.comp_exp_supermartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) :
    Supermartingale (fun i ω => Real.exp (f i ω)) ℱ μ := by
  sorry
