import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_union_left {α β} [DecidableEq α] [DecidableEq β]
    [DecidableEq (α ⊕ β)]
    (s₁ s₂ : Finset α) (t : Finset β) :
    (s₁ ∪ s₂).disjSum t = (s₁.disjSum t) ∪ (s₂.disjSum t) := by
  -- We will show that each set is a subset of the other.
  apply Eq.symm
  apply Eq.symm
  apply Finset.ext
  intro z
  -- Consider an arbitrary element z in the disjoint sum of the union of s₁ and s₂ with t.
  simp only [Finset.mem_disjSum, Finset.mem_union, Finset.mem_singleton]
  -- Simplify the membership conditions for z in the disjoint sum and union.
  aesop