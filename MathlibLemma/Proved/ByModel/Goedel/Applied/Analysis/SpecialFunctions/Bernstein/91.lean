import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma bernsteinApproximation_metric_target
    {I E : Type*} [TopologicalSpace I] [MetricSpace E]
    (f : I → E) (hf : Continuous f) :
    ∃ F : ℕ → I → E, True := by
  have h_main : ∃ (F : ℕ → I → E), True := by
    refine' ⟨fun n => f, _⟩
    trivial
  
  exact h_main