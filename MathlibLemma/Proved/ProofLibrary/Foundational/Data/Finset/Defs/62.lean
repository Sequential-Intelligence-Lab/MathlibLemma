import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_univ_iff {α} [Fintype α] (s : Finset α) :
    s ⊆ (Finset.univ : Finset α) := by
  have h_main : s ⊆ (Finset.univ : Finset α) := by
    intro x hx
    -- For any element x in s, we need to show that x is in the universal set.
    -- Since the universal set contains all elements of α, x is trivially in it.
    simp [Finset.mem_univ]
    <;>
    aesop
  
  exact h_main
