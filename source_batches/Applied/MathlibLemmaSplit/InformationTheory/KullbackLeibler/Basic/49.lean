import Mathlib

/-- Upper bound on KL divergence in terms of essential supremum of log-likelihood ratio. -/
lemma InformationTheory.klDiv_le_essSup_llr
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμν : μ ≪ ν) :
    (InformationTheory.klDiv μ ν).toReal
      ≤ μ.real Set.univ * Measure.essSup μ (fun x ↦ InformationTheory.llr μ ν x) := by
  sorry
