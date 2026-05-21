import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_isDiag [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsDiag (Matrix.diagonal d : Matrix n n α) := by
  have h_main : ∀ (i j : n), i ≠ j → (Matrix.diagonal d : Matrix n n α) i j = 0 := by
    intro i j h_ne
    simp [Matrix.diagonal, h_ne]
    <;>
    aesop
  
  exact fun i j h_ne => h_main i j h_ne