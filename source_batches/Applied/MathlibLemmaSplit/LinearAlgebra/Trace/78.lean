import Mathlib

lemma LinearMap.trace_adjoint_eq_conj_trace
    {𝕜 : Type*} [IsROrC 𝕜]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace 𝕜 M]
    [FiniteDimensional 𝕜 M]
    (f : M →ₗ[𝕜] M) :
    LinearMap.trace 𝕜 M f.adjoint = IsROrC.conj (LinearMap.trace 𝕜 M f) := by
  sorry
