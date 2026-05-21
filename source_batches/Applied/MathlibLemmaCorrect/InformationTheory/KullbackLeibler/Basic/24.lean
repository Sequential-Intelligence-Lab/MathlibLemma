import Mathlib

/-- KL divergence is jointly convex in both arguments. -/
lemma InformationTheory.convexOn_klDiv
    {α : Type*} [MeasurableSpace α]
    [InformationTheory.IsFiniteMeasure (Measure.dirac (Classical.arbitrary α))] :
    ConvexOn ℝ
      {p : Measure α × Measure α | True}
      (fun p ↦ (InformationTheory.klDiv p.1 p.2).toReal) := by
  sorry
