import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.max'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    a = b := by
  have h₁ : a ≤ b := by
    have h₂ : a ≤ a := by
      exact le_refl a
    have h₃ : a ≤ a ↔ a ≤ b := h a ha
    have h₄ : a ≤ b := by
      have h₅ : a ≤ a := le_refl a
      have h₆ : a ≤ a ↔ a ≤ b := h a ha
      exact h₆.mp h₅
    exact h₄
  
  have h₂ : b ≤ a := by
    have h₃ : b ≤ b := by
      exact le_refl b
    have h₄ : b ≤ a ↔ b ≤ b := h b hb
    have h₅ : b ≤ a := by
      have h₆ : b ≤ b := le_refl b
      have h₇ : b ≤ a ↔ b ≤ b := h b hb
      exact h₇.mpr h₆
    exact h₅
  
  have h_main : a = b := by
    have h₃ : a ≤ b := h₁
    have h₄ : b ≤ a := h₂
    exact le_antisymm h₃ h₄
  
  exact h_main