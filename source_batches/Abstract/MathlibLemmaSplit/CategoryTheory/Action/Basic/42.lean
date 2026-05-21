import Mathlib

lemma Action.functorCategoryEquivalence_faithful
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.FunctorCategoryEquivalence.functor (V := V) (G := G)).Faithful := by
  sorry
