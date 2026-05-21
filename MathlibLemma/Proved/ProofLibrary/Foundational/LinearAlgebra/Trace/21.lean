import Mathlib

lemma LinearMap.trace_id_eq_rank_matrix
    {R : Type*} [Field R]
    {n : Type*} [Fintype n] [DecidableEq n] :
    LinearMap.trace R (n → R) (LinearMap.id) =
      (Fintype.card n : R) := by
  classical
  -- Express the trace via a matrix trace with respect to the standard basis
  have h :=
    (LinearMap.trace_eq_matrix_trace
      (b := Pi.basisFun R n)
      (f := (LinearMap.id : (n → R) →ₗ[R] (n → R))))
  -- Now the matrix of the identity is the identity matrix, whose trace is |n|
  simpa [LinearMap.toMatrix_id, Matrix.trace_one] using h
