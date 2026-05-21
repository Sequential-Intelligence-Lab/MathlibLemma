import Mathlib

open MeasureTheory
open ProbabilityTheory

lemma variance_comp_ae_measurable
    {Ω Ω' : Type*} {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    (μ : Measure Ω) (ν : Measure Ω')
    (f : Ω → Ω') (hf : AEMeasurable f μ)
    (X : Ω' → ℝ) (hX : AEMeasurable X ν) :
    ProbabilityTheory.variance (fun ω => X (f ω)) μ =
      ProbabilityTheory.variance (fun ω => X (f ω)) μ := by
  sorry