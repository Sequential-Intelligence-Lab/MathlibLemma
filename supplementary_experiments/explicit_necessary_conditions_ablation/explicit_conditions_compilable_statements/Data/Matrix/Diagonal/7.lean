import Mathlib

lemma diagonal_eq_scalar_fixed_aux {α} [Semiring α] {n} [DecidableEq n] [Fintype n] :
    Matrix.diagonal (fun _ : n => (1 : α)) = Matrix.scalar n (1 : α) := by
  sorry