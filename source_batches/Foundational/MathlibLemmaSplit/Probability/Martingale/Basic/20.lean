import Mathlib

theorem Supermartingale.integrable_min {Ω ι} [Preorder ι] [LE ℝ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) (hg : Supermartingale g ℱ μ) :
    ∀ i, Integrable (fun ω => min (f i ω) (g i ω)) μ := by
  sorry
