import Mathlib

-- Restriction functor res: properties and interactions

lemma Action.res_comp_obj_ρ
    {V : Type*} [Category V]
    {G H K : Type*} [Monoid G] [Monoid H] [Monoid K]
    (f : G →* H) (g : H →* K) (M : Action V K) (x : G) :
    ((Action.res (V := V) f).obj ((Action.res (V := V) g).obj M)).ρ x =
      M.ρ (g (f x)) := by
  sorry
