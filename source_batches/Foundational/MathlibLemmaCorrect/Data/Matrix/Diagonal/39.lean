import Mathlib

lemma diag_block [Zero α] (A₁₁ : Matrix m m α) (A₁₂ : Matrix m n α)
    (A₂₁ : Matrix n m α) (A₂₂ : Matrix n n α) :
    diag (Matrix.block A₁₁ A₁₂ A₂₁ A₂₂) =
      Sum.elim (diag A₁₁) (diag A₂₂) := by
  sorry
