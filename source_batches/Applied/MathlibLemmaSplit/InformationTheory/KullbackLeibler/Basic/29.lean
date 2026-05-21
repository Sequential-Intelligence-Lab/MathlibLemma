import Mathlib

/-- KL divergence between a probability measure and a Dirac measure. -/
lemma InformationTheory.klDiv_prob_dirac
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [ProbabilityTheory.IsProbabilityMeasure μ]
    (x : α) :
    InformationTheory.klDiv μ (Measure.dirac x) = ∞ := by
  sorry
