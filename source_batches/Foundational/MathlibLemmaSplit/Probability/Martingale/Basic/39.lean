import Mathlib

theorem Martingale.comp_negPart_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => Real.negPart (f i ω)) ℱ μ := by
  sorry
