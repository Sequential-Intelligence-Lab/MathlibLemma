import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

variable {n : Type _} {α : Type _}

theorem diagonal_submatrix_of_injective [Zero α] [DecidableEq n]
    (d : n → α) (e : n → n) (he : Function.Injective e) :
    (Matrix.diagonal d).submatrix e e = Matrix.diagonal (d ∘ e) := by
  funext i j
  simp [Matrix.submatrix_apply, Matrix.diagonal_apply, Function.comp_apply]
  all_goals
    try { split_ifs <;> try { simp_all [he.eq_iff] } <;> try { tauto } }