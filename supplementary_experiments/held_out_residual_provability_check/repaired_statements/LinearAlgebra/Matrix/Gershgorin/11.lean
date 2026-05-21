import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma norm_le_of_mem_closedBall_origin {E : Type*} [NormedAddCommGroup E]
    [NormedSpace K E] {x : E} {r : ℝ}
    (hx : x ∈ Metric.closedBall (0 : E) r) :
    ‖x‖ ≤ r := by
  sorry
