import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diagonal_diag_eq_self_of_isDiag [Zero α] [DecidableEq n]
    {A : Matrix n n α} (h : Matrix.IsDiag A) :
    Matrix.diagonal (Matrix.diag A) = A := by
  ext i j
  by_cases h' : i = j
  · -- Case i = j
    have h_eq : i = j := h'
    simp only [h_eq]
    have h1 : Matrix.diag A i = A i i := by
      simp [Matrix.diag_apply]
    simp [Matrix.diagonal_apply_eq, h1]
  · -- Case i ≠ j
    have h2 : i ≠ j := h'
    have h3 : A i j = 0 := by
      apply h
      exact h2
    simp [Matrix.diagonal_apply_ne, h3, h2]