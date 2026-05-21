import Mathlib

lemma LinearMap.trace_alt_of_skewAdjoint
    {R : Type*} [IsROrC R]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (hf : f.adjoint = -f) :
    LinearMap.trace R M f ∈ Set.Icc (0 : R) 0 := by
  sorry
