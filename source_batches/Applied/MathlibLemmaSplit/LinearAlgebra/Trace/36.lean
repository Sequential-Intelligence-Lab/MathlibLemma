import Mathlib

lemma LinearMap.trace_eq_algebra_trace
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [FiniteDimensional R A]
    (f : A →ₗ[R] A) :
    LinearMap.trace R A f = Algebra.trace R A f := by
  sorry
