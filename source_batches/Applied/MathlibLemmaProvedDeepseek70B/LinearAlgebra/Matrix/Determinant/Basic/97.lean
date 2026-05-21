import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_shear2D (k : ℝ) :
    (Matrix.of fun i j : Fin 2 =>
      if i = 0 ∧ j = 0 then 1
      else if i = 0 ∧ j = 1 then k
      else if i = 1 ∧ j = 0 then 0
      else 1 : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by
  -- Compute the determinant of the 2x2 matrix
  rw [Matrix.det_fin_two]
  -- Simplify the expression using the given matrix entries
  <;> simp [Matrix.of_apply]
  -- Normalize the numerical expression
  <;> norm_num
  -- Simplify the algebraic expression
  <;> ring
  -- Normalize the numerical expression again
  <;> norm_num
  -- Simplify the algebraic expression again
  <;> ring
  -- Normalize the numerical expression again
  <;> norm_num