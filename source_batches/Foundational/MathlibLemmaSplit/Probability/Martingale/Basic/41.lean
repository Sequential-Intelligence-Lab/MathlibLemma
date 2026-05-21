import Mathlib

theorem Submartingale.comp_abs_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Submartingale f ℱ μ) :
    Submartingale (fun i ω => |f i ω|) ℱ μ := by
  sorry
