import Mathlib

lemma Action.forget_createLimits
    {V : Type*} [Category V] [HasLimits V]
    {G : Type*} [Monoid G] :
    CreatesLimits (Action.forget V G) := by
  sorry
