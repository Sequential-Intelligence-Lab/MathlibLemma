import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.incidenceSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.incidenceSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.Inc e x := by
  have h_imp : G.incidenceSet x = (∅ : Set β) → ∀ e, ¬ G.Inc e x := by
    intro h e h_inc
    have h₁ : e ∈ G.incidenceSet x := by
      rw [Graph.mem_incidenceSet]
      exact h_inc
    rw [h] at h₁
    exact Set.not_mem_empty _ h₁
  
  have h_conv : (∀ e, ¬ G.Inc e x) → G.incidenceSet x = (∅ : Set β) := by
    intro h
    apply Set.eq_empty_of_forall_not_mem
    intro e he
    have h₁ : G.Inc e x := by
      rw [Graph.mem_incidenceSet] at he
      exact he
    exact h e h₁
  
  have h_main : G.incidenceSet x = (∅ : Set β) ↔ ∀ e, ¬ G.Inc e x := by
    constructor
    · -- Prove the forward direction: if incidenceSet x = ∅, then ∀ e, ¬ Inc e x
      exact h_imp
    · -- Prove the backward direction: if ∀ e, ¬ Inc e x, then incidenceSet x = ∅
      exact h_conv
  
  exact h_main