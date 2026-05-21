import Mathlib

lemma diagonal_eq_scalar_fixed_aux {α} [Semiring α] {n} [DecidableEq n] [Fintype n] :
    Matrix.diagonal (fun _ : n => (1 : α)) = Matrix.scalar n (1 : α) := by
  ext i j
  by_cases hij : i = j
  · subst hij
    simp [Matrix.scalar, Matrix.diagonal]
  · simp [Matrix.scalar, Matrix.diagonal, hij]
