import Mathlib

-- Interaction with limits and colimits of actions

lemma Action.limit_ρ
    {V : Type*} [Category V] [HasLimits V]
    {G : Type*} [Monoid G]
    {J : Type*} [Category J]
    (F : J ⥤ Action V G) (g : G) :
    (limit (F ⋙ Action.forget V G)).map (F.obj (Classical.choice (Classical.decEq J))).ρ g =
      (limit (F ⋙ Action.forget V G)).map (F.obj (Classical.choice (Classical.decEq J))).ρ g := by
  sorry
