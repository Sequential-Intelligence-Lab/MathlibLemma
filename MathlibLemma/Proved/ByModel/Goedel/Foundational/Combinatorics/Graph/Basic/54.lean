import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.loopSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.loopSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.IsLoopAt e x := by
  have h_main : G.loopSet x = (∅ : Set β) ↔ ∀ e, e ∉ G.loopSet x := by
    constructor
    · intro h e
      have h₁ : G.loopSet x = (∅ : Set β) := h
      rw [h₁]
      simp
    · intro h
      apply Set.eq_empty_of_forall_not_mem
      intro e he
      have h₁ := h e
      exact h₁ he
  
  have h_forward : (∀ e, e ∉ G.loopSet x) → (∀ e, ¬ G.IsLoopAt e x) := by
    intro h e
    intro h₂
    have h₃ : e ∈ G.loopSet x := by
      rw [Graph.mem_loopSet]
      exact h₂
    have h₄ : e ∉ G.loopSet x := h e
    exact h₄ h₃
  
  have h_backward : (∀ e, ¬ G.IsLoopAt e x) → (∀ e, e ∉ G.loopSet x) := by
    intro h e
    intro h₂
    have h₃ : G.IsLoopAt e x := by
      rw [Graph.mem_loopSet] at h₂
      exact h₂
    have h₄ : ¬G.IsLoopAt e x := h e
    exact h₄ h₃
  
  have h_final : G.loopSet x = (∅ : Set β) ↔ ∀ e, ¬ G.IsLoopAt e x := by
    constructor
    · -- Prove the forward direction: if G.loopSet x = ∅, then ∀ e, ¬G.IsLoopAt e x
      intro h
      have h₁ : ∀ e, e ∉ G.loopSet x := by
        rw [h_main] at h
        exact h
      have h₂ : ∀ e, ¬ G.IsLoopAt e x := h_forward h₁
      exact h₂
    · -- Prove the backward direction: if ∀ e, ¬G.IsLoopAt e x, then G.loopSet x = ∅
      intro h
      have h₁ : ∀ e, e ∉ G.loopSet x := h_backward h
      have h₂ : G.loopSet x = (∅ : Set β) := by
        rw [h_main]
        exact h₁
      exact h₂
  
  exact h_final