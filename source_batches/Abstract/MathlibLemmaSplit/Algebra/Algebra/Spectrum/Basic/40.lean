import Mathlib

lemma resolvent.injective_on_resolventSet
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) :
    Set.InjOn (spectrum.resolvent a) (resolventSet R a) := by
  sorry
