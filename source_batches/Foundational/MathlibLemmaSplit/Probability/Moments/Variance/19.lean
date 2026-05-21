import Mathlib

lemma variance_comp_measurePreserving {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {ν : Measure Ω'}
    (f : Ω → Ω') (hf : MeasurePreserving f μ ν)
    (X : Ω' → ℝ) (hX : AEMeasurable X ν) :
    ProbabilityTheory.variance (fun ω => X (f ω)) μ =
      ProbabilityTheory.variance X ν := by
  sorry
