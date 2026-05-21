import Mathlib

lemma lp.mem_closedBall_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f g : lp E p) (r : ℝ) :
    g ∈ Metric.closedBall f r ↔ ‖g - f‖ ≤ r := by
  sorry
