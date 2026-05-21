import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-- If a sequence is Cauchy with respect to the extended nonnegative reals `ENNReal`,
given by an `EMetricSpace`, it is Cauchy in the induced metric space when all distances
are finite. -/
theorem CauchySeq_of_EMetric_CauchySeq
    {X : Type*} [EMetricSpace X]
    (hfin : ∀ x y : X, edist x y < ⊤)
    {u : ℕ → X} (hc : CauchySeq u) :
    CauchySeq u := by
  exact hc