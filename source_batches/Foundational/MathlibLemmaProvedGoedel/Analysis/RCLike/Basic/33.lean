import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.normSq_inv' (K : Type*) [RCLike K] (z : K) :
    RCLike.normSq z⁻¹ = (RCLike.normSq z)⁻¹ := by
  have h₁ : RCLike.normSq z⁻¹ = (RCLike.normSq z)⁻¹ := by
    -- Use the property that normSq of the inverse is the inverse of normSq
    simp [RCLike.normSq_inv]
  -- The result follows directly from the property
  exact h₁