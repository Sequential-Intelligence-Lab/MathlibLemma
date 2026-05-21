import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

variable {α n : Type _}

theorem diagonal_transpose_eq_self [Zero α] [Fintype n] [DecidableEq n] (d : n → α) :
    (Matrix.diagonal d)ᵀ = Matrix.diagonal d := by
  ext i j
  simp [Matrix.diagonal, Matrix.transpose_apply]
  by_cases h : i = j
  · -- Case i = j
    have h1 : j = i := by
      exact h.symm
    rw [h1]
    all_goals simp [h]
  · -- Case i ≠ j
    have h2 : j ≠ i := by
      intro h_eq
      have h3 : i = j := by
        exact h_eq.symm
      exfalso
      exact h h3
    simp [h, h2]