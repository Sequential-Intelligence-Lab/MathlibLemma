import Mathlib

lemma Action.actionPunitEquivalence_counitIso_app
    {V : Type*} [Category V] (X : V) :
    ((Action.actionPunitEquivalence (V := V)).counitIso.app X).hom =
      𝟙 X := by
  sorry
