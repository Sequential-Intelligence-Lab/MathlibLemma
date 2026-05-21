import Mathlib

lemma closedBall_union_closedBall_subset
    {E : Type*} [PseudoMetricSpace E] [Sub E] [Norm E]
    (x y : E) (r s : ℝ) :
    Metric.closedBall x r ∪ Metric.closedBall y s ⊆
      Metric.closedBall x (r + ‖x - y‖ + s) := by
  sorry