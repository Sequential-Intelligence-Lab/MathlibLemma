import Mathlib

theorem Submartingale.integrable_max {Ω ι} [Preorder ι] [LE ℝ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hg : Submartingale g ℱ μ) :
    ∀ i, Integrable (fun ω => max (f i ω) (g i ω)) μ := by
  sorry
