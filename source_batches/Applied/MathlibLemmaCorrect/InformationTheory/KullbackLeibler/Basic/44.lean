import Mathlib

/-- KL divergence is jointly lower semicontinuous in densities in L¹. -/
lemma InformationTheory.lowerSemicontinuous_klDiv_L1
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    LowerSemicontinuous (fun fg : (α → ℝ) × (α → ℝ) ↦
      InformationTheory.klDiv (Measure.ofRealDensity ν fg.1)
        (Measure.ofRealDensity ν fg.2)) := by
  sorry
