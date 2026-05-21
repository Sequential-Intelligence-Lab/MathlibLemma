import Mathlib

lemma Action.functorCategoryEquivalence_unitIso_hom_app_V
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (M : Action V G) :
    ((Action.FunctorCategoryEquivalence (V := V) (G := G)).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry
