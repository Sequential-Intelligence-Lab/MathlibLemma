import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem subset_of_closure {X : Type*} [TopologicalSpace X] (A : Set X) : A ⊆ closure A := by
  exact subset_closure


lemma spectrum.subset_of_compact_resolventSet
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hcompact : IsCompact (resolventSet R a)) :
    spectrum R a ⊆ closure (spectrum R a) := by 
  exact subset_of_closure (spectrum R a)