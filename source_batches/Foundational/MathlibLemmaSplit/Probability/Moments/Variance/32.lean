import Mathlib

lemma evariance_comp_subtype_val {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {s : Set Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.evariance (fun x : s => X x) (μ.restrict s) =
      ProbabilityTheory.evariance (fun ω => X ω) (μ.restrict s) := by
  sorry
