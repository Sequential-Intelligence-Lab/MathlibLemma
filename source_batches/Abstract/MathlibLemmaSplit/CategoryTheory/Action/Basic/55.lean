import Mathlib

lemma Action.forget_obj_ρ
    {V : Type*} [Category V] {G : Type*} [Monoid G] (M : Action V G) :
    (Action.forget V G).obj M = M.V := by
  sorry
