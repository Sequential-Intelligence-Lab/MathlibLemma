import Mathlib

lemma Action.functorCategoryEquivalence_counitIso_app_obj
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (F : SingleObj G ⥤ V) (X : SingleObj G) :
    ((Action.FunctorCategoryEquivalence (V := V) (G := G)).counitIso.app F).hom.app X =
      𝟙 (F.obj X) := by
  sorry
