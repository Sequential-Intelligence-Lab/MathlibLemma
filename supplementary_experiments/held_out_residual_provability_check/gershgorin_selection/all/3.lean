import Mathlib

lemma subset_closedBall_of_norm_sub_le
    {E : Type*} [PseudoMetricSpace E] [Sub E] [Norm E]
    (x : E) {r : ℝ} (hr : 0 ≤ r) :
    {y : E | ‖y - x‖ ≤ r} ⊆ Metric.closedBall x r := by
  sorry