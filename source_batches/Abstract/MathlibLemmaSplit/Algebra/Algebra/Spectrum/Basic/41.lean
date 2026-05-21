import Mathlib

lemma resolvent.continuousOn_resolventSet
    {R A : Type*} [TopologicalSpace R] [NormedRing A]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    ContinuousOn (spectrum.resolvent a) (resolventSet R a) := by
  sorry
