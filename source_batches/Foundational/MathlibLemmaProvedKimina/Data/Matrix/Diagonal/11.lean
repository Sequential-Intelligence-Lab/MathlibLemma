import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v

open Matrix

lemma diagonal_inj {α : Type u} {n : Type v} [Zero α] [DecidableEq n] :
    Function.LeftInverse
      (Matrix.diag : Matrix n n α → n → α)
      (Matrix.diagonal : (n → α) → Matrix n n α) := by
  intro v
  funext i
  simp [Matrix.diag, Matrix.diagonal]
  all_goals try { split_ifs <;> try simp }