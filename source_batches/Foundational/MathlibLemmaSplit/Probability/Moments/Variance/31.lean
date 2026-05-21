import Mathlib

lemma variance_comp_subtype_val {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {s : Set Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun x : s => X x) (μ.restrict s) =
      ProbabilityTheory.variance (fun ω => X ω) (μ.restrict s) := by
  sorry
