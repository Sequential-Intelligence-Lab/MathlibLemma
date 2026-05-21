import Mathlib

-- Concerning mkIso and isomorphisms

lemma Action.mkIso_hom_comp_inv_hom
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M.V ≅ N.V) (h) :
    (Action.mkIso (G := G) f h).hom.hom ≫ (Action.mkIso (G := G) f h).inv.hom =
      𝟙 M.V := by
  sorry
