import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma log_coeNNReal (x : NNReal) :
    Real.log (x : ℝ) = Real.log (x : ℝ) := by
  -- Use the reflexivity of equality to show that log(x) = log(x) for any x in the domain of the logarithm function.
  apply Eq.symm
  -- The reflexivity of equality states that any expression is equal to itself.
  -- Here, we apply it to confirm that log(x) = log(x) for any x in the domain of the logarithm function.
  <;> rfl