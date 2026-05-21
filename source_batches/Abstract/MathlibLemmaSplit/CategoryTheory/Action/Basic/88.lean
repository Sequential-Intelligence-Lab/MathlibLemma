import Mathlib

lemma Action.Iso.conj_ρ_injective
    {V : Type*} [Category V]
    {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ≅ N) :
    Function.Injective fun g => N.ρ g := by
  sorry
