import Mathlib

lemma Action.resEquiv_unitIso_app_obj
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) (M : Action V H) :
    ((Action.resEquiv (V := V) (G := G) (H := H) e).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry
