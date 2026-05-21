import Mathlib

/-- KL divergence is nonnegative for subprobability measures. -/
lemma InformationTheory.klDiv_subprob_nonneg
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (hμ : μ Set.univ ≤ 1) (hν : ν Set.univ ≤ 1) :
    0 ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry
