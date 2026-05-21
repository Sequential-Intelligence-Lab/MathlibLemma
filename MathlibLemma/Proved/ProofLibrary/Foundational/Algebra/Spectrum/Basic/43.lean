import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.isClosed_of_proper_resolventSet_open
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) (hopen : IsOpen (resolventSet R a))
    (hproper : resolventSet R a ≠ Set.univ) :
    IsClosed (spectrum R a) := by
  have h1 : spectrum R a = Set.univ \ (resolventSet R a) := by
    ext r
    simp [spectrum, resolventSet]
  rw [h1]
  have h2 : IsOpen (resolventSet R a) := hopen
  have h3 : IsClosed (Set.univ \ (resolventSet R a)) := by
    have h4 : (Set.univ \ (resolventSet R a)) = (resolventSet R a)ᶜ := by
      ext x
      simp
    rw [h4]
    apply IsOpen.isClosed_compl
    exact h2
  exact h3
