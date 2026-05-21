import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_isSymm
    {n : Type _} {α : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsSymm (Matrix.diagonal d) := by
  have h_main : Matrix.transpose (Matrix.diagonal d) = Matrix.diagonal d := by
    ext i j
    simp [Matrix.transpose_apply, Matrix.diagonal]
    <;>
    by_cases h : i = j <;>
    simp [h]
    <;>
    (try { aesop }) <;>
    (try { simp_all [eq_comm] }) <;>
    (try { congr <;> simp_all [eq_comm] })
    <;>
    (try { aesop })
  
  have h_final : Matrix.IsSymm (Matrix.diagonal d) := by
    rw [Matrix.IsSymm]
    exact h_main
  
  exact h_final