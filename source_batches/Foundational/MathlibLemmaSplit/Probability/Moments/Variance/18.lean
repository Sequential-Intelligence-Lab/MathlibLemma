import Mathlib

lemma variance_mono_ae_le [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    {X Y : Ω → ℝ} (hX : AEMeasurable X μ) (hY : AEMeasurable Y μ)
    (hXY : ∀ᵐ ω ∂μ, |X ω| ≤ |Y ω|) :
    ProbabilityTheory.variance X μ ≤ ProbabilityTheory.variance Y μ := by
  sorry
