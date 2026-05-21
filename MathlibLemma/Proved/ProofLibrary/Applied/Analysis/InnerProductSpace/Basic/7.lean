import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma inner_sub_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    inner ℝ x (y - z) = inner ℝ x y - inner ℝ x z := by
  have h_main : inner ℝ x (y - z) = inner ℝ x y - inner ℝ x z := by
    -- Use the linearity property of the inner product in the second argument
    rw [inner_sub_right]
    <;>
    simp [sub_eq_add_neg]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  exact h_main
