import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.loopSet_eq_empty_of_no_loops {G : Graph α β} (x : α)
    (h : ∀ e, ¬ G.IsLoopAt e x) :
    G.loopSet x = (∅ : Set β) := by
  have h_main : G.loopSet x = ∅ := by
    apply Set.eq_empty_of_forall_not_mem
    intro e he
    have h₁ : G.IsLoopAt e x := by
      -- Use the definition of loopSet to get the property of e
      rw [Graph.loopSet] at he
      exact he
    -- Use the given condition to derive a contradiction
    have h₂ : ¬G.IsLoopAt e x := h e
    exact h₂ h₁
  
  exact h_main