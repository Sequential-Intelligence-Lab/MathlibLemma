import Mathlib

lemma Equivalence.mapAction_functor_preservesColimits
    {V W : Type*} [Category V] [Category W]
    [HasColimits V] [HasColimits W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    PreservesColimits (Equivalence.mapAction (V := V) (W := W) G E).functor := by
  sorry
