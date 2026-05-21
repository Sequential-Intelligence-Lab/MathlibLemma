import Mathlib

lemma LinearMap.trace_symm_of_orthogonal
    {R : Type*} [IsROrC R]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (hf : LinearIsometry f f.adjoint) :
    LinearMap.trace R M f =
      LinearMap.trace R M f.adjoint := by
  sorry
