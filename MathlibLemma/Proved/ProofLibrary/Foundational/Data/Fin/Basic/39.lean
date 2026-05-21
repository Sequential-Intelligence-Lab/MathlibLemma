import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.eq_zero_or_pos {n : ℕ} [NeZero n] (i : Fin n) : i = 0 ∨ 0 < i := by
  have h_main : i.val = 0 ∨ 0 < i.val := by
    by_cases h : i.val = 0
    · exact Or.inl h
    · exact Or.inr (Nat.pos_of_ne_zero h)
  
  have h_final : i = 0 ∨ 0 < i := by
    cases h_main with
    | inl h =>
      -- Case: i.val = 0
      have h₁ : i = 0 := by
        apply Fin.ext
        simp [h]
      exact Or.inl h₁
    | inr h =>
      -- Case: 0 < i.val
      have h₁ : 0 < i := by
        -- Use the fact that 0 < i.val to show 0 < i in Fin n
        have h₂ : (0 : ℕ) < i.val := h
        have h₃ : (0 : Fin n) < i := by
          -- Compare the values of 0 and i in Fin n
          simp [Fin.ext_iff, Fin.val_zero] at h₂ ⊢
          <;> omega
        exact h₃
      exact Or.inr h₁
  
  exact h_final
