import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_inj {α : Type u} {n : Type v} [Zero α] [DecidableEq n] :
    Function.LeftInverse
      (Matrix.diag : Matrix n n α → n → α)
      (Matrix.diagonal : (n → α) → Matrix n n α) := by
  have h_main : ∀ (f : n → α), Matrix.diag (Matrix.diagonal f) = f := by
    intro f
    ext i
    simp [Matrix.diag, Matrix.diagonal]
    <;>
    aesop
  
  -- Use the main result to prove the left inverse property
  refine' fun f => _
  have h₁ : Matrix.diag (Matrix.diagonal f) = f := h_main f
  exact h₁
