import Mathlib

-- Equivalence.mapAction lemmas

lemma Equivalence.mapAction_functor_full
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    (Equivalence.mapAction (V := V) (W := W) G E).functor.Full := by
  sorry
