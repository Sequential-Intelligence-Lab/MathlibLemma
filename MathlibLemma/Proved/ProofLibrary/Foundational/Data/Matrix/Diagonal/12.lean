import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_comp_diagonal [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.diag (Matrix.diagonal d) = d := by
  have h_main : ∀ (i : n), Matrix.diag (Matrix.diagonal d) i = d i := by
    intro i
    -- Use the definition of Matrix.diag and Matrix.diagonal to simplify the expression
    simp [Matrix.diag, Matrix.diagonal]
    <;>
    rfl
  
  have h_final : Matrix.diag (Matrix.diagonal d) = d := by
    -- Use function extensionality to prove that the two functions are equal
    funext i
    -- Apply the result from h_main to each index i
    exact h_main i
  
  exact h_final
