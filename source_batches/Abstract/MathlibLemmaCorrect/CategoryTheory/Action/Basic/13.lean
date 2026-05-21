import Mathlib

lemma Action.ρ_monoid_hom_injective
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {A : Action V G} (h : Function.Injective (fun g => A.ρ g)) :
    Function.Injective A.ρ := by
  sorry
