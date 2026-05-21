import Mathlib

lemma diag_blockDiagonal [Zero α] (M : n → Matrix m m α) :
    diag (Matrix.blockDiagonal M) = fun i => (M i) i i := by
  sorry
