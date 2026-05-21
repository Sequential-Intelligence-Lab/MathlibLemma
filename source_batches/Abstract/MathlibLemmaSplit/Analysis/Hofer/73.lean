import Mathlib

/-- If a sequence is Cauchy with respect to the extended nonnegative reals `ENNReal`,
given by an `EMetricSpace`, it is Cauchy in the induced metric space when all distances
are finite. -/
lemma CauchySeq_of_EMetric_CauchySeq
    {X : Type*} [EMetricSpace X]
    (hfin : ∀ x y : X, edist x y < ⊤)
    {u : ℕ → X} (hc : CauchySeq u) :
    @CauchySeq X (EMetricSpace.toMetricSpace) u := by
  sorry
