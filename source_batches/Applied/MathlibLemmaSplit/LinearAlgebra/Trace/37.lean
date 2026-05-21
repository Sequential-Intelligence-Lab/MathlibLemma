import Mathlib

lemma LinearMap.trace_ker_eq_zero_of_rank_lt
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M]
    (f : M →ₗ[R] M) (h : (finrank R (LinearMap.ker f)) ≠ 0) :
    LinearMap.trace R M f = 0 := by
  sorry
