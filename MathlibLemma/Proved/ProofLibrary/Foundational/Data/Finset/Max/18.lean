import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.max'_eq_of_mem {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s) (hle : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    s.max' hs = a ↔ s.max' hs = b := by
  have h_ab : a ≤ b := by
    have h₁ : a ≤ a ↔ a ≤ b := hle a ha
    have h₂ : a ≤ a := by exact le_rfl
    have h₃ : a ≤ b := by
      simpa [h₂] using h₁
    exact h₃
  
  have h_ba : b ≤ a := by
    have h₁ : b ≤ a ↔ b ≤ b := hle b hb
    have h₂ : b ≤ b := by exact le_rfl
    have h₃ : b ≤ a := by
      simpa [h₂] using h₁
    exact h₃
  
  have h_a_eq_b : a = b := by
    have h₁ : a ≤ b := h_ab
    have h₂ : b ≤ a := h_ba
    exact le_antisymm h₁ h₂
  
  have h_main : s.max' hs = a ↔ s.max' hs = b := by
    rw [h_a_eq_b]
    <;>
    simp [h_a_eq_b]
    <;>
    tauto
  
  exact h_main
