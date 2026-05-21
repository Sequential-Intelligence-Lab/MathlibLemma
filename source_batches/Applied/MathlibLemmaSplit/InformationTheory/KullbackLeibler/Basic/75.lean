import Mathlib

/-- KL divergence controls misclassification probability in hypothesis testing. -/
lemma InformationTheory.hypothesis_testing_bound
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (A : Set α) :
    μ A + Real.exp (- (InformationTheory.klDiv μ ν).toReal) * ν Aᶜ ≥ 1 := by
  sorry
