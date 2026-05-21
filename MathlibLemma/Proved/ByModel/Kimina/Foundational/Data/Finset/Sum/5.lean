import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem disjSum_union_right {α β : Type _} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∪ t₂) = (s.disjSum t₁) ∪ (s.disjSum t₂) := by
  ext x
  simp [Finset.mem_disjSum, Finset.mem_union]
  <;> try { cases x <;> try { simp [Finset.mem_union] <;> try { tauto } } }