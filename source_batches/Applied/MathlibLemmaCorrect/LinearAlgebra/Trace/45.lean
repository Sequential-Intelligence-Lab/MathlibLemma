import Mathlib

lemma LinearMap.trace_endMul_left
    {R : Type*} [CommRing R]
    {A : Type*} [Semiring A] [Algebra R A]
    [FiniteDimensional R A]
    (a : A) :
    LinearMap.trace R A (Algebra.lmul R A a) =
      Algebra.trace R A a := by
  sorry
