import Mathlib

open MeasureTheory

/-- KL divergence is nonnegative for subprobability measures. -/
lemma klDiv_subprob_nonneg
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (hμ : μ Set.univ ≤ 1) (hν : ν Set.univ ≤ 1) :
    0 ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry