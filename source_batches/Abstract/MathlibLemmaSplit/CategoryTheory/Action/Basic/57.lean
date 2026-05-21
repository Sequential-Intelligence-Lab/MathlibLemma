import Mathlib

lemma Action.actionPunitEquivalence_inverse_obj
    {V : Type*} [Category V] (X : V) :
    (Action.actionPunitEquivalence (V := V)).inverse.obj X =
      Action.trivial (V := V) PUnit X := by
  sorry
