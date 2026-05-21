import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem bernsteinApproximation_metric_target
    {I E : Type*} [TopologicalSpace I] [MetricSpace E]
    (f : I → E) (hf : Continuous f) :
    ∃ F : ℕ → I → E, True := by
  use (λ _ : ℕ => f)
  all_goals trivial