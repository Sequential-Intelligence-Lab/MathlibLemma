import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.fixedPoints_prod
    [Monoid M] [MulAction M α] [MulAction M β] :
    MulAction.fixedPoints M (α × β) =
      MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β := by
  have h_subset : MulAction.fixedPoints M (α × β) ≤ MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β := by
    intro x hx
    have h₁ : ∀ (m : M), m • x = x := hx
    have h₂ : ∀ (m : M), m • x.1 = x.1 := by
      intro m
      have h₃ : m • x = x := h₁ m
      have h₄ : m • x.1 = x.1 := by
        have h₅ : (m • x).1 = x.1 := by
          rw [h₃]
          <;> simp
        have h₆ : (m • x).1 = m • x.1 := by simp [Prod.smul_def]
        rw [h₆] at h₅
        exact h₅
      exact h₄
    have h₃ : ∀ (m : M), m • x.2 = x.2 := by
      intro m
      have h₄ : m • x = x := h₁ m
      have h₅ : m • x.2 = x.2 := by
        have h₆ : (m • x).2 = x.2 := by
          rw [h₄]
          <;> simp
        have h₇ : (m • x).2 = m • x.2 := by simp [Prod.smul_def]
        rw [h₇] at h₆
        exact h₆
      exact h₅
    have h₄ : x.1 ∈ MulAction.fixedPoints M α := by
      exact h₂
    have h₅ : x.2 ∈ MulAction.fixedPoints M β := by
      exact h₃
    exact ⟨h₄, h₅⟩
  
  have h_superset : MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β ≤ MulAction.fixedPoints M (α × β) := by
    intro x hx
    have h₁ : x.1 ∈ MulAction.fixedPoints M α := hx.1
    have h₂ : x.2 ∈ MulAction.fixedPoints M β := hx.2
    have h₃ : ∀ (m : M), m • x.1 = x.1 := h₁
    have h₄ : ∀ (m : M), m • x.2 = x.2 := h₂
    have h₅ : ∀ (m : M), m • (x.1, x.2) = (x.1, x.2) := by
      intro m
      have h₆ : m • x.1 = x.1 := h₃ m
      have h₇ : m • x.2 = x.2 := h₄ m
      simp [Prod.smul_def, h₆, h₇]
    exact h₅
  
  have h_main : MulAction.fixedPoints M (α × β) = MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β := by
    apply Set.Subset.antisymm
    · -- Prove the first subset relation: MulAction.fixedPoints M (α × β) ≤ MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β
      exact h_subset
    · -- Prove the second subset relation: MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β ≤ MulAction.fixedPoints M (α × β)
      exact h_superset
  
  exact h_main