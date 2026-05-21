import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.fixedPoints_subset_iff [Monoid M] [MulAction M α] (S : Set α) :
    MulAction.fixedPoints M α ⊆ S ↔
      ∀ a ∈ MulAction.fixedPoints M α, a ∈ S := by
  constructor <;> simp [MulAction.fixedPoints, Set.subset_def]
  -- Prove the forward direction: if the set of fixed points is a subset of S, then every fixed point is in S.
  <;> intro x hx
  -- Prove the reverse direction: if every fixed point is in S, then the set of fixed points is a subset of S.
  <;> exact hx