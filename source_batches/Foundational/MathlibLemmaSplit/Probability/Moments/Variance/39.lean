import Mathlib

lemma variance_map_subtype {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {s : Set Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun x : s => X x) (μ.restrict s) =
      ProbabilityTheory.variance X (μ.restrict s) := by
  sorry
