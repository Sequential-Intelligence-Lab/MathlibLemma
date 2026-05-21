import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.mem_loopSet_iff {G : Graph α β} {x : α} {e : β} :
    e ∈ G.loopSet x ↔ G.IsLoopAt e x := by
  have h₁ : e ∈ G.loopSet x ↔ G.IsLoopAt e x := by
    constructor
    · intro h
      -- Prove the forward direction: if e ∈ G.loopSet x, then G.IsLoopAt e x
      simp [Graph.loopSet, Set.mem_setOf_eq] at h ⊢
      <;> aesop
    · intro h
      -- Prove the reverse direction: if G.IsLoopAt e x, then e ∈ G.loopSet x
      simp [Graph.loopSet, Set.mem_setOf_eq] at h ⊢
      <;> aesop
  exact h₁