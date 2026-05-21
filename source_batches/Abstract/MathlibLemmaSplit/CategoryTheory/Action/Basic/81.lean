import Mathlib

lemma Equivalence.mapAction_unitIso_app
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W)
    (M : Action V G) :
    ((Equivalence.mapAction (V := V) (W := W) G E).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry
