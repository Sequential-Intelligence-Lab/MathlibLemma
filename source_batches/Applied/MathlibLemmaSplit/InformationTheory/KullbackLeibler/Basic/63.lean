import Mathlib

/-- If KL divergence is small, RN-derivative is close to 1 in L¹. -/
lemma InformationTheory.L1_dist_rnDeriv_le_sqrt_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (hμν : μ ≪ ν)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    ∫ x, |(μ.rnDeriv ν x).toReal - 1| ∂ν
      ≤ Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
  sorry
