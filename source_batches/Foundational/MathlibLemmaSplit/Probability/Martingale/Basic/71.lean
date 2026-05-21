import Mathlib

theorem Submartingale.sq_submartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => (f i ω)^2) ℱ μ := by
  sorry
