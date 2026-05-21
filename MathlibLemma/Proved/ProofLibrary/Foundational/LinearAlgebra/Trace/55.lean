import Mathlib

lemma LinearMap.trace_mul_scalarMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (r : R) :
    ((r • (1 : Matrix n n R))).trace = (Fintype.card n : R) * r := by
  classical
  -- Expand the trace as a sum over the diagonal, compute each diagonal entry,
  -- then sum the constant and convert nsmul to multiplication.
  simp [Matrix.trace, Matrix.smul_apply, Matrix.one_apply,
        Finset.sum_const, nsmul_eq_mul, mul_comm]
