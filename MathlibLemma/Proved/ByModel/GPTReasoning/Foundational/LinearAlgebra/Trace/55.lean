import Mathlib

lemma LinearMap.trace_mul_scalarMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (r : R) :
    ((r • (1 : Matrix n n R))).trace = (Fintype.card n : R) * r := by
  classical
  -- Expand the definition of trace and simplify
  simp [Matrix.trace, Matrix.one_apply, Finset.card_univ, nsmul_eq_mul]