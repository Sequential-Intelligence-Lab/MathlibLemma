import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_congr'
    {α} {n : Type _} [Zero α] [DecidableEq n]
    (d₁ d₂ : n → α)
    (h : d₁ = d₂) :
    Matrix.diagonal d₁ = (Matrix.diagonal d₂ : Matrix n n α) := by
  have h_main : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
    rw [h]
    <;>
    simp [Matrix.ext_iff]
    <;>
    aesop
  
  exact h_main