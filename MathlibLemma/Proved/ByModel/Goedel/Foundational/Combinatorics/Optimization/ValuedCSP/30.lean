import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma support_subset_iff {α β} [Zero β] (f g : α → β) :
    (Function.support f ⊆ Function.support g) ↔
      ∀ x, g x = 0 → f x = 0 := by
  have h_imp : (Function.support f ⊆ Function.support g) → (∀ x, g x = 0 → f x = 0) := by
    intro h_subset x hx
    by_contra h
    have h₁ : x ∈ Function.support f := by
      -- Prove that x is in the support of f because f x ≠ 0
      have h₂ : f x ≠ 0 := by
        intro h₃
        apply h
        simp_all
      -- Use the definition of Function.support to show x ∈ support f
      simp [Function.support, Set.mem_setOf_eq] at h₂ ⊢
      <;> tauto
    -- Since support f ⊆ support g, x is in the support of g
    have h₂ : x ∈ Function.support g := h_subset h₁
    -- But g x = 0 implies x is not in the support of g, leading to a contradiction
    have h₃ : g x ≠ 0 := by
      simp [Function.support, Set.mem_setOf_eq] at h₂ ⊢
      <;> tauto
    apply h₃
    simp_all
  
  have h_converse : (∀ x, g x = 0 → f x = 0) → (Function.support f ⊆ Function.support g) := by
    intro h_forall
    intro x hx
    -- Assume x is in the support of f, i.e., f x ≠ 0
    have h₁ : f x ≠ 0 := by
      simp [Function.support, Set.mem_setOf_eq] at hx ⊢
      <;> tauto
    -- We need to show that x is in the support of g, i.e., g x ≠ 0
    by_contra h₂
    -- Assume for contradiction that g x = 0
    have h₃ : g x = 0 := by
      simp [Function.support, Set.mem_setOf_eq] at h₂ ⊢
      <;> tauto
    -- By the given condition, if g x = 0, then f x = 0
    have h₄ : f x = 0 := h_forall x h₃
    -- This contradicts f x ≠ 0
    apply h₁
    simp_all
  
  have h_main : (Function.support f ⊆ Function.support g) ↔ (∀ x, g x = 0 → f x = 0) := by
    constructor
    · -- Prove the forward direction: support f ⊆ support g → ∀ x, g x = 0 → f x = 0
      intro h
      exact h_imp h
    · -- Prove the backward direction: (∀ x, g x = 0 → f x = 0) → support f ⊆ support g
      intro h
      exact h_converse h
  
  apply h_main