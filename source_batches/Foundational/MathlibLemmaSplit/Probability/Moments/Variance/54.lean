import Mathlib

lemma variance_map_comp {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω'} {f : Ω' → Ω}
    (X : Ω → ℝ) (hf : Measurable f) :
    ProbabilityTheory.variance (fun x => X (f x)) μ =
      ProbabilityTheory.variance X (μ.map f) := by
  sorry
