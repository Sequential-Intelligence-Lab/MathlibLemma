import Mathlib

lemma Action.functorCategoryEquivalence_inverse_faithful
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.FunctorCategoryEquivalence.inverse (V := V) (G := G)).Faithful := by
  sorry
