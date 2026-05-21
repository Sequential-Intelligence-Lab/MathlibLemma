import Mathlib

lemma Action.res_full_of_bijective
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H] (f : G →* H)
    (hf : Function.Bijective f) :
    (Action.res (V := V) f).Full := by
  sorry
