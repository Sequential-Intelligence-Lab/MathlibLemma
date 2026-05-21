import Mathlib

lemma Equivalence.mapAction_counitIso_app
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W)
    (M : Action W G) :
    ((Equivalence.mapAction (V := V) (W := W) G E).counitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry
