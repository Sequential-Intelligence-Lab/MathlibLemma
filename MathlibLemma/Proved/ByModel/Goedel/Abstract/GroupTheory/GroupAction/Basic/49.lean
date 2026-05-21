import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.fixedPoints_inter
    [Monoid M] [MulAction M α] (s t : Set α)
    (hs : s ⊆ MulAction.fixedPoints M α)
    (ht : t ⊆ MulAction.fixedPoints M α) :
    s ∩ t ⊆ MulAction.fixedPoints M α := by
  have h_main : s ∩ t ⊆ MulAction.fixedPoints M α := by
    intro x hx
    -- Since x is in s ∩ t, it is in s.
    have hx' : x ∈ s := hx.1
    -- Using the assumption s ⊆ MulAction.fixedPoints M α, we get x ∈ MulAction.fixedPoints M α.
    have h : x ∈ MulAction.fixedPoints M α := hs hx'
    -- Therefore, x is in the fixed points of M in α.
    exact h
  -- The main statement follows directly from the above reasoning.
  exact h_main