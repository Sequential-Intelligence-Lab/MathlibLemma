import Mathlib

-- FunctorCategoryEquivalence related lemmas

lemma Action.functorCategoryEquivalence_ρ
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (M : Action V G) (g : G) :
    ((Action.FunctorCategoryEquivalence.functor (V := V) (G := G)).obj M).map g = M.ρ g := by
  sorry
