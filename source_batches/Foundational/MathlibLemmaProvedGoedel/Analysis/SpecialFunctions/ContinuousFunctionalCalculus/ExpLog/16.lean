import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma CFC_exp_zero_𝕜
  {A : Type*} [NormedRing A] [StarRing A]
  {𝕜 : Type*} [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)] :
  Real.exp 0 = (1 : ℝ) := by
  have h : Real.exp 0 = (1 : ℝ) := by
    -- Use the known lemma that the exponential of 0 is 1
    rw [Real.exp_zero]
    <;> norm_num
  
  -- The result follows directly from the lemma
  exact h