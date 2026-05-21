import Mathlib

lemma Action.res_faithful_iff
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H] (f : G →* H) :
    (Action.res (V := V) f).Faithful := by
  sorry
