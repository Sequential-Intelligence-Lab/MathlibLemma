import Mathlib

open Matrix

lemma LinearMap.trace_symm_of_symmMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : A.IsSymm) :
    A.trace = (A.transpose).trace := by
  sorry