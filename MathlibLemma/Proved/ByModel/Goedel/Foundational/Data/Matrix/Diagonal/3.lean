import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_congr [Zero α] [DecidableEq n] {d₁ d₂ : n → α}
    (h : ∀ i, d₁ i = d₂ i) : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
  have h_main : ∀ (i j : n), (Matrix.diagonal d₁) i j = (Matrix.diagonal d₂) i j := by
    intro i j
    by_cases ij : i = j
    · -- Case: i = j
      have h₁ : (Matrix.diagonal d₁) i j = d₁ i := by
        rw [ij]
        simp [Matrix.diagonal_apply_eq]
      have h₂ : (Matrix.diagonal d₂) i j = d₂ i := by
        rw [ij]
        simp [Matrix.diagonal_apply_eq]
      rw [h₁, h₂]
      -- Use the hypothesis to show d₁ i = d₂ i
      exact h i
    · -- Case: i ≠ j
      have h₁ : (Matrix.diagonal d₁) i j = 0 := by
        apply Matrix.diagonal_apply_ne
        <;> simp_all
      have h₂ : (Matrix.diagonal d₂) i j = 0 := by
        apply Matrix.diagonal_apply_ne
        <;> simp_all
      rw [h₁, h₂]
  
  have h_final : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
    ext i j
    apply h_main
  
  exact h_final