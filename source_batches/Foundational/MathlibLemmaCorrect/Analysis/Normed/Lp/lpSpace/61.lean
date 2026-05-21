import Mathlib

lemma lp.single_mem_closedBall
    {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    lp.single p i x ∈ Metric.closedBall 0 ‖x‖ := by
  sorry
