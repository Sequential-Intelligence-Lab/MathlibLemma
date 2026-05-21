import Mathlib

lemma norm_sum_le_of_pairwise_disjoint_closedBall {K E ι : Type*}
    [NormedField K] [NormedAddCommGroup E] [NormedSpace K E] [Fintype ι]
    (c : ι → E) (r : ι → ℝ)
    (hc : Function.Injective c)
    (hr : ∀ i, 0 ≤ r i)
    (hdisj : Pairwise (fun i j => i ≠ j → Disjoint
      (Metric.closedBall (c i) (r i)) (Metric.closedBall (c j) (r j))))
    (x : E)
    (hx : ∀ i, x ∈ Metric.closedBall (c i) (r i)) :
    ‖x‖ ≤ ∑ i, (r i + ‖c i‖) := by
  sorry