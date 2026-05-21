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
  have h_compl : spectrum R a = (resolventSet R a)ᶜ := by
    apply Set.ext
    intro x
    simp [spectrum, resolventSet, Set.mem_compl_iff]
    <;> tauto
  
  have h_closed : IsClosed (spectrum R a) := by
    rw [h_compl]
    exact hopen.isClosed_compl
  
  exact h_closed