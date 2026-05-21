import Mathlib

lemma resolvent.comp_apply_eq_ringInverse_sub
    {R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (a : A) (r : R) :
    f (spectrum.resolvent a r) = Ring.inverse (algebraMap R B r - f a) := by
  sorry
