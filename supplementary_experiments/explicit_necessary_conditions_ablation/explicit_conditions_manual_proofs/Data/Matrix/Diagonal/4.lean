import Mathlib

lemma diagonal_comp_congr' {α : Type _} {m n : Type _} [Zero α] [DecidableEq n]
    {d : n → α} {e₁ e₂ : m → n}
    (he : ∀ i, e₁ i = e₂ i) :
    Matrix.submatrix (Matrix.diagonal d) e₁ e₁ =
      Matrix.submatrix (Matrix.diagonal d) e₂ e₂ := by
  ext i j
  simp [he i, he j]
