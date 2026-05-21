import Mathlib

lemma spectrum.mem_of_aeval_minpoly_eq_zero
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    [FiniteDimensional R A]
    (a : A) (r : R)
    (h : (minpoly R a).Eval r = 0) :
    r ∈ spectrum R a := by
  sorry
