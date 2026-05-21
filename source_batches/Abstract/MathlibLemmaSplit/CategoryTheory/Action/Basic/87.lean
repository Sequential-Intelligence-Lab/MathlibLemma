import Mathlib

-- Miscellaneous interaction lemmas

lemma Action.Iso.conj_ρ_eq
    {V : Type*} [Category V]
    {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ≅ N) (g : G) :
    ((Action.forget V G).map (f.hom)).Hom =
      ((Action.forget V G).mapIso f).hom := by
  sorry
