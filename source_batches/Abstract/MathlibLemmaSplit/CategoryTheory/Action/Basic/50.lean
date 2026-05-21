import Mathlib

lemma Action.forget_reflectsMono
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    ReflectsMonomorphisms (Action.forget V G) := by
  sorry
