import Mathlib

/-- KL divergence is strictly convex in its first argument. -/
lemma InformationTheory.strictConvexOn_klDiv_left
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    StrictConvexOn ℝ {μ : Measure α | True}
      (fun μ ↦ (InformationTheory.klDiv μ ν).toReal) := by
  sorry
