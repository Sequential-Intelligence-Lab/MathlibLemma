import Mathlib

open Matrix

lemma diagonal_mul_inv
    (n : Type _) [DecidableEq n] [Fintype n]
    (α : Type _) [DivisionRing α]
    (d : n → α)
    (h : ∀ i, d i ≠ 0) :
    (Matrix.diagonal d : Matrix n n α) *
      (Matrix.diagonal fun i => (d i)⁻¹) =
    (1 : Matrix n n α) := by
  ext i j
  by_cases hij : i = j
  · subst hij
    simp [h]
  · simp [hij]

lemma inv_mul_diagonal
    (n : Type _) [DecidableEq n] [Fintype n]
    (α : Type _) [DivisionRing α]
    (d : n → α)
    (h : ∀ i, d i ≠ 0) :
    (Matrix.diagonal (fun i => (d i)⁻¹) : Matrix n n α) *
      (Matrix.diagonal d) =
    (1 : Matrix n n α) := by
  ext i j
  by_cases hij : i = j
  · subst hij
    simp [h]
  · simp [hij]
