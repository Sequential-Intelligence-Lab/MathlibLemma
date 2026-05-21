import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, a ≤ x ↔ b ≤ x) :
    a = b := by
  have h₁ : b ≤ a := by
    have h₂ : a ≤ a ↔ b ≤ a := h a ha
    have h₃ : a ≤ a := by exact le_rfl
    have h₄ : b ≤ a := by
      have h₅ : a ≤ a ↔ b ≤ a := h a ha
      have h₆ : a ≤ a := by exact le_rfl
      -- Since a ≤ a is true, we can deduce b ≤ a from the equivalence
      have h₇ : b ≤ a := by
        have h₈ : a ≤ a := by exact le_rfl
        have h₉ : b ≤ a := by
          simp_all
        exact h₉
      exact h₇
    exact h₄
  
  have h₂ : a ≤ b := by
    have h₃ : a ≤ b ↔ b ≤ b := h b hb
    have h₄ : b ≤ b := by exact le_rfl
    have h₅ : a ≤ b := by
      have h₆ : a ≤ b ↔ b ≤ b := h b hb
      have h₇ : b ≤ b := by exact le_rfl
      -- Since b ≤ b is true, we can deduce a ≤ b from the equivalence
      have h₈ : a ≤ b := by
        have h₉ : b ≤ b := by exact le_rfl
        have h₁₀ : a ≤ b := by
          simp_all
        exact h₁₀
      exact h₈
    exact h₅
  
  have h₃ : a = b := by
    -- Use the antisymmetry of the linear order to conclude that a = b
    have h₄ : a ≤ b := h₂
    have h₅ : b ≤ a := h₁
    exact le_antisymm h₄ h₅
  
  exact h₃