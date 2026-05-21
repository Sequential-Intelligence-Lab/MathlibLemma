import Mathlib

/-- KL divergence with respect to a sub-σ-algebra is non-increasing (conditional expectation). -/
lemma InformationTheory.klDiv_condexp_le
    {α : Type*} [MeasurableSpace α]
    (m' : MeasurableSpace α) [MeasurableSingletonClass α]
    (μ ν : Measure α) :
    InformationTheory.klDiv (μ.trim m') (ν.trim m')
      ≤ InformationTheory.klDiv μ ν := by
  sorry
