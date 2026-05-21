import Mathlib

lemma diagonal_reindex_embedding_lemma {n α : Type _} [Zero α] [DecidableEq n]
    (d : n → α) (e : n ↪ n) :
    Matrix.submatrix (Matrix.diagonal d) e e = Matrix.diagonal (d ∘ e) := by
  simpa using Matrix.submatrix_diagonal_embedding d e
