import Mathlib

lemma spectrum.mem_closure_resolventSet_boundary
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ closure (resolventSet R a) := by
  sorry
