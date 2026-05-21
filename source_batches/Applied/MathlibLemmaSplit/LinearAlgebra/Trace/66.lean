import Mathlib

lemma LinearMap.trace_isROrC_selfAdjoint_real
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace ℝ M]
    [FiniteDimensional ℝ M]
    (f : M →ₗ[ℝ] M) (hf : f.adjoint = f) :
    LinearMap.trace ℝ M f ∈ Set.Icc (0 : ℝ) (Real.norm (LinearMap.trace ℝ M f)) := by
  sorry
