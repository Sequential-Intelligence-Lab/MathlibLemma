import Mathlib

lemma Functor.mapActionCongr_naturality
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G]
    {F F' : V ⥤ W} (e : F ≅ F')
    (M N : Action V G) (φ : M ⟶ N) :
    ((Functor.mapActionCongr (G := G) e).hom.app M) ≫
        ((F'.mapAction G).map φ) =
      ((F.mapAction G).map φ) ≫
        ((Functor.mapActionCongr (G := G) e).hom.app N) := by
  sorry
