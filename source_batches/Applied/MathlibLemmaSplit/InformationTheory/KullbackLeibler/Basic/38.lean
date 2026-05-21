import Mathlib

/-- KL divergence between subprobability measures is finite. -/
lemma InformationTheory.klDiv_subprob_lt_top
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (hμ : μ Set.univ ≤ 1) (hν : ν Set.univ ≤ 1) :
    InformationTheory.klDiv μ ν < ∞ := by
  sorry
