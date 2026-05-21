import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma vecMulVec_diag [Mul α] (w : m → α) (v : m → α) :
    (w * v) = fun i => w i * v i := by
  have h_main : (w * v) = fun i => w i * v i := by
    funext i
    <;> rfl
  
  apply h_main