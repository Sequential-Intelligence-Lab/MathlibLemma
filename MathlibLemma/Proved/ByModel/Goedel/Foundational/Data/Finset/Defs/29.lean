import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_empty_iff {α} {s : Finset α} :
    s ⊆ (∅ : Finset α) ↔ s = ∅ := by
  have h_subset_empty_imp_empty : s ⊆ (∅ : Finset α) → s = ∅ := by
    intro h
    apply Finset.eq_empty_of_forall_not_mem
    intro x hx
    have h₁ : x ∈ (∅ : Finset α) := h hx
    exact Finset.not_mem_empty x h₁
  
  have h_empty_imp_subset_empty : s = ∅ → s ⊆ (∅ : Finset α) := by
    intro h
    rw [h]
    <;> simp
  
  exact ⟨h_subset_empty_imp_empty, h_empty_imp_subset_empty⟩