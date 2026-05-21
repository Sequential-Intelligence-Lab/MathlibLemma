import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma norm_sum_le_of_pairwise_disjoint_closedBall {E : Type*} [NormedAddCommGroup E]
    [NormedSpace K E] [Finite ι] {c : ι → E} {r : ι → ℝ}
    (hc : Function.Injective c)
    (hr : ∀ i, 0 ≤ r i)
    (hdisj : Pairwise (fun i j => i ≠ j → Disjoint
      (Metric.closedBall (c i) (r i)) (Metric.closedBall (c j) (r j))))
    (x : E)
    (hx : ∀ i, x ∈ Metric.closedBall (c i) (r i)) :
    ‖x‖ ≤ ∑ i, (r i + ‖c i‖) := by
  sorry
