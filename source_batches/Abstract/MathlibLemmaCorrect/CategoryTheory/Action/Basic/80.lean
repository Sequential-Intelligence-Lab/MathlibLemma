import Mathlib

lemma Equivalence.mapAction_functor_faithful
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    (Equivalence.mapAction (V := V) (W := W) G E).functor.Faithful := by
  sorry
