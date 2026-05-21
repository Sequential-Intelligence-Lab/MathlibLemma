import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_eq_scalar_iff
    [Semiring α] [DecidableEq n] [Fintype n]
    (d : n → α) (a : α) :
    Matrix.diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
  have h_imp : Matrix.diagonal d = Matrix.scalar n a → (∀ i, d i = a) := by
    intro h
    intro i
    have h₁ := congr_arg (fun m : Matrix n n α => m i i) h
    simp [Matrix.diagonal, Matrix.scalar] at h₁
    <;>
    (try cases n <;> simp_all (config := {decide := true})) <;>
    (try aesop)
    <;>
    (try simp_all [Matrix.diagonal, Matrix.scalar])
    <;>
    (try aesop)
  
  have h_conv : (∀ i, d i = a) → Matrix.diagonal d = Matrix.scalar n a := by
    intro h
    ext i j
    by_cases h_ij : i = j
    · -- Case: i = j
      have h₂ : d i = a := h i
      simp [h_ij, Matrix.diagonal, Matrix.scalar, h₂]
      <;>
      aesop
    · -- Case: i ≠ j
      simp [h_ij, Matrix.diagonal, Matrix.scalar]
      <;>
      aesop
  
  have h_main : Matrix.diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
    constructor
    · -- Prove the forward direction: if Matrix.diagonal d = Matrix.scalar n a, then ∀ i, d i = a
      intro h
      exact h_imp h
    · -- Prove the backward direction: if ∀ i, d i = a, then Matrix.diagonal d = Matrix.scalar n a
      intro h
      exact h_conv h
  
  exact h_main