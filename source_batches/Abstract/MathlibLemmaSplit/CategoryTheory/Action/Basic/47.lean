import Mathlib

lemma Action.forget_createColimits
    {V : Type*} [Category V] [HasColimits V]
    {G : Type*} [Monoid G] :
    CreatesColimits (Action.forget V G) := by
  sorry
