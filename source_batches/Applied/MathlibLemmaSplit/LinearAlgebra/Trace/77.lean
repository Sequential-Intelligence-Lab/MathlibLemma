import Mathlib

lemma LinearMap.trace_skewSymm
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : A.IsSkewSymm) :
    A.trace = 0 := by
  sorry
