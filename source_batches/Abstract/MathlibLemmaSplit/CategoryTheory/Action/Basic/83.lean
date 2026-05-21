import Mathlib

lemma Equivalence.mapAction_functor_preservesLimits
    {V W : Type*} [Category V] [Category W]
    [HasLimits V] [HasLimits W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    PreservesLimits (Equivalence.mapAction (V := V) (W := W) G E).functor := by
  sorry
