import Mathlib

lemma Action.res_reflectsIso_of_injective
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H] (f : G →* H)
    (hf : Function.Injective f) :
    ReflectsIsomorphisms (Action.res (V := V) f) := by
  sorry
