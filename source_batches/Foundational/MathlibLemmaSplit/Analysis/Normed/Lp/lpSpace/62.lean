import Mathlib

lemma lp.single_mem_ball
    {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) {x : E i} {r : ℝ}
    (hx : ‖x‖ < r) :
    lp.single p i x ∈ Metric.ball 0 r := by
  sorry
