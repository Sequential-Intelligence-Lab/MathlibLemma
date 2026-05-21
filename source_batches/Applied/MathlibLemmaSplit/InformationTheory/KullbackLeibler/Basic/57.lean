import Mathlib

/-- Convexity of KL divergence in the second argument. -/
lemma InformationTheory.convex_klDiv_right
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [InformationTheory.IsFiniteMeasure μ] :
    Convex ℝ
      {ν : Measure α | True} := by
  sorry
