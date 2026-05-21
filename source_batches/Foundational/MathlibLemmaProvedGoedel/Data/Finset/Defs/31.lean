import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.eq_empty_of_subset_empty {α} {s : Finset α}
    (h : s ⊆ (∅ : Finset α)) : s = ∅ := by
  have h_main : ∀ (x : α), x ∉ s := by
    intro x hx
    have h₁ : x ∈ (∅ : Finset α) := h hx
    exact Finset.not_mem_empty x h₁
  
  have h_final : s = ∅ := by
    apply Finset.eq_empty_of_forall_not_mem
    intro x hx
    exact h_main x hx
  
  exact h_final