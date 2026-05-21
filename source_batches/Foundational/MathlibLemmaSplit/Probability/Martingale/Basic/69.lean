import Mathlib

theorem Submartingale.comp_monotone_convex {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) {φ : ℝ → ℝ}
    (hφ : ConvexOn ℝ Set.univ φ) (hmono : Monotone φ) :
    Submartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry
