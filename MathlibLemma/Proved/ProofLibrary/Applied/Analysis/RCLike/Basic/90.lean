import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.im_comp_ofReal (K : Type*) [RCLike K] :
    RCLike.im ∘ (fun x : ℝ => (x : K)) = fun _ => (0 : ℝ) := by
  -- Use the ext tactic to extensionally prove equality of functions.
  ext
  -- Simplify the composition using the property of the image function.
  simp [RCLike.im]
  -- Use the aesop tactic to automatically solve the remaining goals.
  <;> aesop
