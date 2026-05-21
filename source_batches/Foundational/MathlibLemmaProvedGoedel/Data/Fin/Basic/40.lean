import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.eq_last_or_lt_last {n : ℕ} (i : Fin (n + 1)) : i = Fin.last n ∨ i < Fin.last n := by
  have h₁ : i.val ≤ n := by
    have h₁₁ : i.val < n + 1 := i.is_lt
    omega
  
  have h₂ : i.val < n ∨ i.val = n := by
    by_cases h : i.val < n
    · exact Or.inl h
    · have h₂₁ : i.val = n := by
        have h₂₂ : i.val ≤ n := h₁
        have h₂₃ : ¬i.val < n := h
        omega
      exact Or.inr h₂₁
  
  have h₃ : i = Fin.last n ∨ i < Fin.last n := by
    cases h₂ with
    | inl h₂ =>
      -- Case: i.val < n
      have h₃₁ : i < Fin.last n := by
        -- Prove that i < Fin.last n
        have h₃₂ : i.val < (Fin.last n).val := by
          simp [Fin.last, Fin.val_mk] at h₂ ⊢
          <;> omega
        -- Use the fact that the values are comparable to prove the Fin elements are comparable
        exact Fin.lt_iff_val_lt_val.mpr h₃₂
      exact Or.inr h₃₁
    | inr h₂ =>
      -- Case: i.val = n
      have h₃₁ : i = Fin.last n := by
        -- Prove that i = Fin.last n
        apply Fin.ext
        simp [Fin.last, h₂]
        <;> omega
      exact Or.inl h₃₁
  
  exact h₃