import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_union_right {α β : Type _} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∪ t₂) = (s.disjSum t₁) ∪ (s.disjSum t₂) := by
  ext x
  cases x
  · -- Case: x = Sum.inl a
    simp [Finset.disjSum, Finset.mem_union, Finset.mem_image, Sum.inl_ne_inr]
  · -- Case: x = Sum.inr b
    simp [Finset.disjSum, Finset.mem_union, Finset.mem_image, Sum.inl_ne_inr]