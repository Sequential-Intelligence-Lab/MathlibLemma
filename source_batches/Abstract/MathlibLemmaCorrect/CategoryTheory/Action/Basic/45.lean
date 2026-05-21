import Mathlib

-- Forgetful functor and concrete structure lemmas

lemma Action.forget_reflectsIsomorphisms
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    ReflectsIsomorphisms (Action.forget V G) := by
  sorry
