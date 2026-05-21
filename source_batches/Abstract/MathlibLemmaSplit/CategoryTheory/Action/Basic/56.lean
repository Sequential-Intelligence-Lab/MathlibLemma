import Mathlib

-- PUnit action equivalence lemmas

lemma Action.actionPunitEquivalence_functor_obj
    {V : Type*} [Category V]
    (X : Action V PUnit) :
    (Action.actionPunitEquivalence (V := V)).functor.obj X = X.V := by
  sorry
