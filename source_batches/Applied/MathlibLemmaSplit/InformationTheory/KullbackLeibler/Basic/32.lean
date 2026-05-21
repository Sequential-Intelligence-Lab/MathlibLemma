import Mathlib

/-- Scaling both measures by the same positive constant does not change KL divergence. -/
lemma InformationTheory.klDiv_smul_smul
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (c : ℝ≥0∞) (hc : c ≠ 0) :
    InformationTheory.klDiv (c • μ) (c • ν) = InformationTheory.klDiv μ ν := by
  sorry
