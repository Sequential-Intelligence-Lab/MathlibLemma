import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Complete_lattice_lemma (X : Type*) [CompleteLattice X] (S : Set X)
    (hS : S = { x | ∃ s : Finset X, x = sSup s }) : IsLeast (Set.Ici (sSup S)) (sSup S) := by
  constructor
  · -- Show that sSup S is in the set
    simp
  · -- Show that sSup S is the least element in the set
    intro x hx
    simpa using hx