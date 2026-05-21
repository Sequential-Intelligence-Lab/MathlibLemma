import Mathlib

/-- KL divergence is continuous in the first argument when densities vary continuously in L¹. -/
lemma InformationTheory.continuous_klDiv_of_L1
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    Continuous (fun (f : α → ℝ) ↦
      InformationTheory.klDiv (Measure.ofRealDensity ν f) ν) := by
  sorry
