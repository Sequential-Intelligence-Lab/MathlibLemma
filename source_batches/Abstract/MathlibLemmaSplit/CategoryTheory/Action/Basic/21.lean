import Mathlib

lemma Action.Hom.comm_apply
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) (g : G) :
    M.ρ g ≫ f.hom = f.hom ≫ N.ρ g := by
  sorry
