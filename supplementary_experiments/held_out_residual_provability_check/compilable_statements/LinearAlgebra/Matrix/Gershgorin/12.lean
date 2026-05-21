import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma mem_closedBall_smul_iff {E : Type*} [NormedAddCommGroup E]
    [NormedSpace K E] {a : K} (ha : a ≠ 0) (x y : E) (r : ℝ) :
    a • x ∈ Metric.closedBall (a • y) (‖a‖ * r) ↔
      x ∈ Metric.closedBall y r := by
  sorry
