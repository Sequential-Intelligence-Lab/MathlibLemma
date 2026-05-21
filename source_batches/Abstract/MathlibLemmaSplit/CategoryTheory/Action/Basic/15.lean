import Mathlib

lemma Action.ρAut_injective {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G) :
    Function.Injective (A.ρAut) := by
  sorry
