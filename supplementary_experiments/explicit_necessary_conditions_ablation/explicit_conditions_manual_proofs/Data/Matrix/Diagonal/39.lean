import Mathlib

lemma diag_block_fix
    {m n α : Type _} [Zero α] [DecidableEq m] [DecidableEq n]
    (A₁₁ : Matrix m m α) (A₁₂ : Matrix m n α)
    (A₂₁ : Matrix n m α) (A₂₂ : Matrix n n α) :
    Matrix.diag (Matrix.fromBlocks A₁₁ A₁₂ A₂₁ A₂₂) =
      Sum.elim (Matrix.diag A₁₁) (Matrix.diag A₂₂) := by
  funext i
  cases i <;> rfl
