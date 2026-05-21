import Mathlib

lemma LinearMap.trace_real_adjoint_eq_trace
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace ℝ M]
    [FiniteDimensional ℝ M]
    (f : M →ₗ[ℝ] M) :
    LinearMap.trace ℝ M f.adjoint = LinearMap.trace ℝ M f := by
  classical
  let v : OrthonormalBasis (Fin (Module.finrank ℝ M)) ℝ M := stdOrthonormalBasis ℝ M
  -- reduce to a matrix statement in an orthonormal basis
  rw [LinearMap.trace_eq_matrix_trace (R := ℝ) (M := M) (b := v.toBasis) (f := f.adjoint)]
  rw [LinearMap.trace_eq_matrix_trace (R := ℝ) (M := M) (b := v.toBasis) (f := f)]
  -- `adjoint` corresponds to conjugate transpose in an orthonormal basis
  rw [LinearMap.toMatrix_adjoint (v₁ := v) (v₂ := v) (f := f)]
  -- over `ℝ`, conjugation is trivial, so `trace Aᴴ = trace A`
  simpa using (Matrix.trace_conjTranspose (A := LinearMap.toMatrix v.toBasis v.toBasis f))
