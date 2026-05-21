import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma closedBall_image_scalarmult_subset
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (a : K) (x : E) (r : ℝ) :
    (fun y => a • y) '' (Metric.closedBall x r) ⊆
      Metric.closedBall (a • x) (‖a‖ * r) := by
  sorry
