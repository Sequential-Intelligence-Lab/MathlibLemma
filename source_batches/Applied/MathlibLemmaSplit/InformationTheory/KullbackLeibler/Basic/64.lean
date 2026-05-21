import Mathlib

/-- KL divergence between two mutually singular measures is infinite unless both zero. -/
lemma InformationTheory.klDiv_infinite_of_mutuallySingular
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (h : μ ⟂ ν)
    (hμ : μ ≠ 0) (hν : ν ≠ 0) :
    InformationTheory.klDiv μ ν = ∞ := by
  sorry
