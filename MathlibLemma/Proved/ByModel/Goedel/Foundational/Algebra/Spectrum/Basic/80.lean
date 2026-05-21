import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.subset_of_compact_resolventSet
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hcompact : IsCompact (resolventSet R a)) :
    spectrum R a ⊆ closure (spectrum R a) := by
  have h_main : spectrum R a ⊆ closure (spectrum R a) := by
    -- Use the general topological fact that any set is a subset of its closure.
    apply subset_closure
  exact h_main