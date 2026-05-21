import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.eq_zero_or_eq_last {n : ℕ} (i : Fin (n + 1)) (h₀ : i ≤ 0) (h₁ : Fin.last n ≤ i) :
    i = 0 ∨ i = Fin.last n := by
  have h₂ : i.val = 0 := by
    have h₂₁ : i.val ≤ 0 := by
      -- Since `i ≤ 0`, the underlying value of `i` is less than or equal to 0.
      have h₂₁₁ : i.val ≤ (0 : Fin (n + 1)).val := Fin.le_iff_val_le_val.mp h₀
      simpa using h₂₁₁
    -- Since `i.val` is a natural number, `i.val ≤ 0` implies `i.val = 0`.
    have h₂₂ : i.val ≥ 0 := by exact Nat.zero_le _
    omega
  
  have h₃ : n = 0 := by
    have h₃₁ : n ≤ i.val := by
      -- Since `Fin.last n ≤ i`, the underlying value of `Fin.last n` is less than or equal to that of `i`.
      have h₃₂ : (Fin.last n : Fin (n + 1)).val ≤ i.val := Fin.le_iff_val_le_val.mp h₁
      -- The underlying value of `Fin.last n` is `n`.
      have h₃₃ : (Fin.last n : Fin (n + 1)).val = n := by
        simp [Fin.val_last]
      rw [h₃₃] at h₃₂
      exact h₃₂
    -- From `h₂`, we know `i.val = 0`, so `n ≤ 0`.
    have h₃₄ : n ≤ 0 := by
      omega
    -- Since `n` is a natural number, `n ≤ 0` implies `n = 0`.
    have h₃₅ : n ≥ 0 := by
      exact Nat.zero_le n
    omega
  
  have h₄ : i = Fin.last n := by
    have h₄₁ : n = 0 := h₃
    have h₄₂ : i.val = 0 := h₂
    have h₄₃ : (Fin.last n : Fin (n + 1)).val = n := by
      simp [Fin.val_last]
    have h₄₄ : i.val = (Fin.last n : Fin (n + 1)).val := by
      rw [h₄₃]
      <;> simp [h₄₁, h₄₂]
      <;> omega
    -- Using the fact that the values are equal, we can conclude that the elements are equal.
    apply Fin.ext
    <;> simp_all [h₄₁]
    <;> omega
  
  have h₅ : i = 0 ∨ i = Fin.last n := by
    -- Since we have already established that i = Fin.last n, we can directly conclude the disjunction.
    exact Or.inr h₄
  
  exact h₅