import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_submatrix'
    {m n : Type _} {α : Type _}
    (A : Matrix m m α) (e : n → m) :
    Matrix.diag (A.submatrix e e) = Matrix.diag A ∘ e := by
  ext i
  -- For each index i in n, we need to show that the i-th element of diag(A_e) is equal to the i-th element of diag(A) composed with e.
  rw [Matrix.diag_submatrix]
  -- Rewrite using the definition of diag for submatrices.
  <;> rfl