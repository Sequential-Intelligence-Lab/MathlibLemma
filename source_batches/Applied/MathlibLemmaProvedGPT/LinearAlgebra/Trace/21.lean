import Mathlib

lemma LinearMap.trace_id_eq_rank_matrix
    {R : Type*} [Field R]
    {n : Type*} [Fintype n] [DecidableEq n] :
    LinearMap.trace R (n → R) (LinearMap.id) =
      (Fintype.card n : R) := by
  classical
  -- Express the trace via the matrix of `id` in the standard basis
  -- and compute the matrix trace of the identity matrix.
  -- `Pi.basisFun R n` is the standard basis of `n → R`.
  -- `toMatrix_id` shows its matrix is `1`.
  -- The trace of `1` is `Fintype.card n`.
  simpa using
    (LinearMap.trace_eq_matrix_trace (Pi.basisFun R n)
      (LinearMap.id : (n → R) →ₗ[R] (n → R)))