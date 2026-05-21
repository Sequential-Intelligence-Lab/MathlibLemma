import Mathlib

lemma spectrum.nonempty_of_finiteDimensional
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [FiniteDimensional R A]
    (a : A) :
    (spectrum R a).Nonempty := by
  sorry
