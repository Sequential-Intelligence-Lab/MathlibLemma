import Mathlib

lemma Action.mkIso_ρ_conj
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M.V ≅ N.V) (h) (g : G) :
    N.ρ g = ((Action.forget V G).mapIso (Action.mkIso (G := G) f h)).conj (M.ρ g) := by
  sorry
