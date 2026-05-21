import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toRight_eq_toRight_iff {α β} {u v : Finset (α ⊕ β)} :
    u.toRight = v.toRight ↔ ∀ b, .inr b ∈ u ↔ .inr b ∈ v := by
  have h_imp : u.toRight = v.toRight → (∀ b, .inr b ∈ u ↔ .inr b ∈ v) := by
    intro h
    intro b
    have h₁ : (.inr b ∈ u) ↔ (b ∈ u.toRight) := by
      simp [Finset.mem_toRight]
      <;>
      aesop
    have h₂ : (.inr b ∈ v) ↔ (b ∈ v.toRight) := by
      simp [Finset.mem_toRight]
      <;>
      aesop
    have h₃ : (b ∈ u.toRight) ↔ (b ∈ v.toRight) := by
      rw [h]
    have h₄ : (.inr b ∈ u) ↔ (.inr b ∈ v) := by
      rw [h₁, h₃, h₂]
    exact h₄
  
  have h_conv : (∀ b, .inr b ∈ u ↔ .inr b ∈ v) → u.toRight = v.toRight := by
    intro h
    apply Finset.ext
    intro b
    have h₁ : (b ∈ u.toRight) ↔ (.inr b ∈ u) := by
      simp [Finset.mem_toRight]
      <;>
      aesop
    have h₂ : (b ∈ v.toRight) ↔ (.inr b ∈ v) := by
      simp [Finset.mem_toRight]
      <;>
      aesop
    have h₃ : (.inr b ∈ u) ↔ (.inr b ∈ v) := h b
    have h₄ : (b ∈ u.toRight) ↔ (b ∈ v.toRight) := by
      rw [h₁, h₃, h₂]
    exact h₄
  
  exact ⟨h_imp, h_conv⟩
