import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma inner_add_left_iff {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z w : E} :
    inner 𝕜 (x + y) z = inner 𝕜 (x + w) z ↔
      inner 𝕜 y z = inner 𝕜 w z := by
  have h_forward : inner 𝕜 (x + y) z = inner 𝕜 (x + w) z → inner 𝕜 y z = inner 𝕜 w z := by
    intro h
    have h1 : inner 𝕜 (x + y) z = inner 𝕜 x z + inner 𝕜 y z := by
      rw [inner_add_left]
    have h2 : inner 𝕜 (x + w) z = inner 𝕜 x z + inner 𝕜 w z := by
      rw [inner_add_left]
    rw [h1, h2] at h
    -- Now we have inner 𝕜 x z + inner 𝕜 y z = inner 𝕜 x z + inner 𝕜 w z
    -- Subtract inner 𝕜 x z from both sides to get inner 𝕜 y z = inner 𝕜 w z
    have h3 : inner 𝕜 x z + inner 𝕜 y z = inner 𝕜 x z + inner 𝕜 w z := by
      exact h
    -- Use the fact that addition is cancellative to conclude
    have h4 : inner 𝕜 y z = inner 𝕜 w z := by
      apply add_left_cancel
      exact h3
    exact h4
  
  have h_backward : inner 𝕜 y z = inner 𝕜 w z → inner 𝕜 (x + y) z = inner 𝕜 (x + w) z := by
    intro h
    have h1 : inner 𝕜 (x + y) z = inner 𝕜 x z + inner 𝕜 y z := by
      rw [inner_add_left]
    have h2 : inner 𝕜 (x + w) z = inner 𝕜 x z + inner 𝕜 w z := by
      rw [inner_add_left]
    rw [h1, h2]
    -- Now we have inner 𝕜 x z + inner 𝕜 y z and inner 𝕜 x z + inner 𝕜 w z
    -- Since inner 𝕜 y z = inner 𝕜 w z, we can substitute
    rw [h]
    <;>
    simp [add_assoc]
    <;>
    ring
    <;>
    simp_all [add_assoc]
    <;>
    linarith
  
  have h_main : inner 𝕜 (x + y) z = inner 𝕜 (x + w) z ↔ inner 𝕜 y z = inner 𝕜 w z := by
    constructor
    · -- Prove the forward direction: if inner 𝕜 (x + y) z = inner 𝕜 (x + w) z, then inner 𝕜 y z = inner 𝕜 w z
      intro h
      exact h_forward h
    · -- Prove the backward direction: if inner 𝕜 y z = inner 𝕜 w z, then inner 𝕜 (x + y) z = inner 𝕜 (x + w) z
      intro h
      exact h_backward h
  
  exact h_main