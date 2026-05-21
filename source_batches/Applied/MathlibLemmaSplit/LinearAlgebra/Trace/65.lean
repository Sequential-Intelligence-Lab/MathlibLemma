import Mathlib

lemma LinearMap.trace_real_symmetric_nonneg
    {M : Type*} [AddCommGroup M] [Module ℝ M] [InnerProductSpace ℝ M]
    [FiniteDimensional ℝ M]
    (f : M →ₗ[ℝ] M) (hf : f.adjoint = f) :
    0 ≤ LinearMap.trace ℝ M f := by
  sorry
