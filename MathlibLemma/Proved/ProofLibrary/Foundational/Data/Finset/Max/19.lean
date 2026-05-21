import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_eq_of_mem {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s) (hle : ∀ x ∈ s, a ≤ x ↔ b ≤ x) :
    s.min' hs = a ↔ s.min' hs = b := by
  have h_a_eq_b : a = b := by
    have h₁ : b ≤ a := by
      have h₂ : a ≤ a := le_refl a
      have h₃ : a ≤ a ↔ b ≤ a := hle a ha
      have h₄ : b ≤ a := by
        simp [h₂] at h₃
        exact h₃
      exact h₄
    have h₂ : a ≤ b := by
      have h₃ : b ≤ b := le_refl b
      have h₄ : a ≤ b ↔ b ≤ b := hle b hb
      have h₅ : a ≤ b := by
        simp [h₃] at h₄
        exact h₄
      exact h₅
    exact le_antisymm h₂ h₁
  
  have h_main : s.min' hs = a ↔ s.min' hs = b := by
    rw [h_a_eq_b]
    <;>
    simp_all
  
  exact h_main
