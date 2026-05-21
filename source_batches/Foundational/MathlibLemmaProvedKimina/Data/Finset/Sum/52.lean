import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem toRight_eq_toRight_iff {α β} {u v : Finset (α ⊕ β)} :
    u.toRight = v.toRight ↔ ∀ b, .inr b ∈ u ↔ .inr b ∈ v := by
  constructor
  · -- Assume u.toRight = v.toRight, prove ∀ b, .inr b ∈ u ↔ .inr b ∈ v
    intro h
    intro b
    have h3 : (Sum.inr b : α ⊕ β) ∈ u → b ∈ u.toRight := by
      intro h_mem
      simp [Finset.mem_toRight] at h_mem ⊢
      all_goals try { tauto
      }
    have h4 : (Sum.inr b : α ⊕ β) ∈ v → b ∈ v.toRight := by
      intro h_mem
      simp [Finset.mem_toRight] at h_mem ⊢
      all_goals try { tauto
      }
    have h5 : (Sum.inr b : α ⊕ β) ∈ u → (Sum.inr b : α ⊕ β) ∈ v := by
      intro h_mem
      have hb1 : b ∈ u.toRight := h3 h_mem
      have hb2 : b ∈ v.toRight := by
        rw [show u.toRight = v.toRight by exact h] at hb1
        all_goals try { tauto
        }
      have h6 : (Sum.inr b : α ⊕ β) ∈ v := by
        have h7 : b ∈ v.toRight := hb2
        simp [Finset.mem_toRight] at h7 ⊢
        all_goals try { tauto
        }
      exact h6
    have h6 : (Sum.inr b : α ⊕ β) ∈ v → (Sum.inr b : α ⊕ β) ∈ u := by
      intro h_mem
      have hb1 : b ∈ v.toRight := h4 h_mem
      have hb2 : b ∈ u.toRight := by
        rw [show u.toRight = v.toRight by exact h] 
        all_goals try { tauto
        }
      have h7 : (Sum.inr b : α ⊕ β) ∈ u := by
        have h8 : b ∈ u.toRight := hb2
        simp [Finset.mem_toRight] at h8 ⊢
        all_goals try { tauto
        }
      exact h7
    tauto
  · -- Assume ∀ b, .inr b ∈ u ↔ .inr b ∈ v, prove u.toRight = v.toRight
    intro h
    have h2 : ∀ b : β, (b ∈ u.toRight) ↔ (b ∈ v.toRight) := by
      intro b
      have h3 : (Sum.inr b : α ⊕ β) ∈ u ↔ (Sum.inr b : α ⊕ β) ∈ v := by
        apply h
      have h4 : (b ∈ u.toRight) ↔ (Sum.inr b : α ⊕ β) ∈ u := by
        simp [Finset.mem_toRight]
      have h5 : (b ∈ v.toRight) ↔ (Sum.inr b : α ⊕ β) ∈ v := by
        simp [Finset.mem_toRight]
      tauto
    have h3 : u.toRight = v.toRight := by
      apply Finset.ext
      intro b
      specialize h2 b
      tauto
    exact h3