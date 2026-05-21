import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_mul_one
    {α : Type _} {n : Type _} [Semiring α] [DecidableEq n] [Fintype n]
    (d : n → α) :
    Matrix.diagonal d * (1 : Matrix n n α) = Matrix.diagonal d := by
  -- Use the extensionality principle to show that two matrices are equal if their corresponding entries are equal.
  ext i j
  -- Consider the cases where i = j and i ≠ j.
  by_cases hij : i = j <;> simp_all [Matrix.mul_apply, Matrix.diagonal_apply, hij]
  -- For the case i = j, the entry is d_i * 1, which simplifies to d_i.
  -- For the case i ≠ j, the entry is 0 * 1, which simplifies to 0.
  <;> aesop