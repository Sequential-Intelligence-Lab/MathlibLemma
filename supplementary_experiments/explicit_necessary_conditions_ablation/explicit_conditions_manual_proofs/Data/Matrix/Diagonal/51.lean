import Mathlib

lemma diagonal_inv_fixed {α n : Type _} [Fintype n] [DecidableEq n] [Field α]
    (d : n → α) (h : ∀ i, d i ≠ 0) :
    (Matrix.diagonal d)⁻¹ = Matrix.diagonal (fun i => (d i)⁻¹) := by
  apply Matrix.inv_eq_right_inv
  ext i j
  by_cases hij : i = j
  · subst hij
    simp [h]
  · simp [hij]
