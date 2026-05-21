import Mathlib

/-- The pushforward of a probability measure by a continuous proper map between metric spaces
is tight. -/
lemma ProbabilityMeasure.tight_map_proper
    {Ω Ω' : Type*}
    [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    [ProperSpace Ω'] [SigmaCompactSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → Ω'} (hf : Continuous f)
    (hproper : ProperMap f) :
    ∀ ε > (0 : ℝ≥0∞), ∃ K : Set Ω', IsCompact K ∧
      (μ : Measure Ω).map f Kᶜ ≤ ε := by
  sorry
