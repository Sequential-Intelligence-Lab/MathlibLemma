import Mathlib

/-- KL divergence between a Dirac measure and a probability measure. -/
lemma InformationTheory.klDiv_dirac_prob
    {α : Type*} [MeasurableSpace α]
    (x : α) (ν : Measure α) [ProbabilityTheory.IsProbabilityMeasure ν] :
    InformationTheory.klDiv (Measure.dirac x) ν =
      ENNReal.ofReal (Real.log (1 / ν.real {x})) := by
  sorry
