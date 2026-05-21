import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_inj_iff [Zero α] [DecidableEq n] {d₁ d₂ : n → α} :
    Matrix.diagonal d₁ = Matrix.diagonal d₂ ↔ ∀ i, d₁ i = d₂ i := by
  have h_imp : Matrix.diagonal d₁ = Matrix.diagonal d₂ → ∀ i, d₁ i = d₂ i := by
    intro h i
    have h₁ := congr_fun (congr_fun h i) i
    simp [Matrix.diagonal] at h₁
    <;> simp_all [if_pos]
    <;> aesop
  
  have h_converse : (∀ i, d₁ i = d₂ i) → Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
    intro h
    ext i j
    by_cases h₁ : i = j
    · -- Case: i = j
      have h₂ : d₁ i = d₂ i := h i
      simp [Matrix.diagonal, h₁]
      <;> simp_all
    · -- Case: i ≠ j
      simp [Matrix.diagonal, h₁]
      <;> simp_all
  
  have h_main : Matrix.diagonal d₁ = Matrix.diagonal d₂ ↔ ∀ i, d₁ i = d₂ i := by
    constructor
    · -- Prove the forward direction: if the matrices are equal, then the diagonals are equal.
      intro h
      exact h_imp h
    · -- Prove the backward direction: if the diagonals are equal, then the matrices are equal.
      intro h
      exact h_converse h
  
  exact h_main