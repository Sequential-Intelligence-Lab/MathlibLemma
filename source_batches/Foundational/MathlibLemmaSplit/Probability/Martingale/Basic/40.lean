import Mathlib

theorem Supermartingale.comp_abs_supermartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ) :
    Supermartingale (fun i ω => -|f i ω|) ℱ μ := by
  sorry
