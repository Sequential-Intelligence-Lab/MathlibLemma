import Mathlib

lemma diag_kronecker [Semiring α] (A : Matrix m m α) (B : Matrix n n α) :
    diag (Matrix.kronecker A B) =
      fun ij => A ij.1 ij.1 * B ij.2 ij.2 := by
  sorry
