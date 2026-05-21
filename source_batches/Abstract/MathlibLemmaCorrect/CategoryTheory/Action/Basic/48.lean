import Mathlib

lemma Action.forget_preservesFiniteLimits
    {V : Type*} [Category V] [HasFiniteLimits V]
    {G : Type*} [Monoid G] :
    PreservesFiniteLimits (Action.forget V G) := by
  sorry
