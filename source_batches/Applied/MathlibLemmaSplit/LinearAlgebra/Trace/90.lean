import Mathlib

lemma LinearMap.trace_isometryMatrix
    {R : Type*} [LinearOrderedField R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : Aᵀ ⬝ A = 1) :
    A.trace = (Matrix.eigenvalues A).sum := by
  sorry
