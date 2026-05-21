import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.subset_of_compact_resolventSet
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hcompact : IsCompact (resolventSet R a)) :
    spectrum R a ⊆ closure (spectrum R a) := by
  apply subset_closure