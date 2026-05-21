import Mathlib

lemma spectrum.closed_of_compact
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : IsCompact (resolventSet R a)) :
    IsClosed (spectrum R a) := by
  sorry
