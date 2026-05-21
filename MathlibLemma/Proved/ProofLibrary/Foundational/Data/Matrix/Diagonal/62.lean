import Mathlib

lemma diagonal_isSymm
    {n : Type _} {α : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsSymm (Matrix.diagonal d) := by
  -- `IsSymm` means the matrix is equal to its transpose
  unfold Matrix.IsSymm
  -- Mathlib already has the lemma `transpose_diagonal`
  simpa using Matrix.transpose_diagonal d
