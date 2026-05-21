import Mathlib

lemma Action.forget_preservesFiniteColimits
    {V : Type*} [Category V] [HasFiniteColimits V]
    {G : Type*} [Monoid G] :
    PreservesFiniteColimits (Action.forget V G) := by
  sorry
