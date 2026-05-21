import Mathlib

lemma variance_bind {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {f : Ω → Measure Ω'}
    (X : Ω' → ℝ) :
    ProbabilityTheory.variance X (Measure.bind f μ) =
      ProbabilityTheory.variance (fun ω => X) (Measure.bind f μ) := by
  sorry
