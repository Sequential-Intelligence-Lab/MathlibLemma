import Mathlib

theorem Submartingale.add_supermartingale {Ω ι} [Preorder ι]
    [AddLeftMono ℝ] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hg : Supermartingale g ℱ μ)
    (hmono : ∀ i, Integrable (f i + g i) μ) :
    Martingale (fun i ω => f i ω + g i ω) ℱ μ := by
  sorry
