import Mathlib

lemma Action.functorCategoryEquivalence_inverse_ρ
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (F : SingleObj G ⥤ V) (g : G) :
    ((Action.FunctorCategoryEquivalence.inverse (V := V) (G := G)).obj F).ρ g =
      F.map g := by
  sorry
