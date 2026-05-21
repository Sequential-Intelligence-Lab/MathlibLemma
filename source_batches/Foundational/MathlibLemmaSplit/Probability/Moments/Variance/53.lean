import Mathlib

lemma evariance_map {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {f : Ω' → Ω}
    (X : Ω → ℝ) (hf : Measurable f) :
    ProbabilityTheory.evariance (fun x => X (f x)) (Measure.comap f μ) =
      ProbabilityTheory.evariance X μ := by
  sorry
