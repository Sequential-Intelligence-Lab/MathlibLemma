import Mathlib

lemma Action.colimit_ρ
    {V : Type*} [Category V] [HasColimits V]
    {G : Type*} [Monoid G]
    {J : Type*} [Category J]
    (F : J ⥤ Action V G) (g : G) :
    (colimit (F ⋙ Action.forget V G)).desc (Sigma.snd) ≫
      (F.obj (Classical.choice (Classical.decEq J))).ρ g =
      (F.obj (Classical.choice (Classical.decEq J))).ρ g ≫
        (colimit (F ⋙ Action.forget V G)).desc (Sigma.snd) := by
  sorry
