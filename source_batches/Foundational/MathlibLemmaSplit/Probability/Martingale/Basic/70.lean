import Mathlib

theorem Supermartingale.comp_antitone_concave {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) {φ : ℝ → ℝ}
    (hφ : ConcaveOn ℝ Set.univ φ) (hmono : Antitone φ) :
    Supermartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry
