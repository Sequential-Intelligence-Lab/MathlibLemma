import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_kronecker [Semiring α] (A : Matrix m m α) (B : Matrix n n α) :
    Matrix.diag (Matrix.kronecker A B) =
      fun ij : m × n =>
        A ij.1 ij.1 * B ij.2 ij.2 := by
  have h_main : Matrix.diag (Matrix.kronecker A B) = fun ij : m × n => A ij.1 ij.1 * B ij.2 ij.2 := by
    funext ij
    -- Simplify the expression using the definition of Matrix.diag and Matrix.kronecker
    simp [Matrix.diag_apply, Matrix.kronecker_apply, Prod.ext_iff]
    <;>
    aesop
  
  rw [h_main]
