import Mathlib

lemma Action.resCongr_naturality
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    {f f' : G →* H} (h : f = f')
    (M N : Action V H) (φ : M ⟶ N) :
    ((Action.resCongr (V := V) (G := G) (H := H) (f := f) (f' := f') h).hom.app M) ≫
        (Action.res (V := V) f').map φ =
      (Action.res (V := V) f).map φ ≫
        ((Action.resCongr (V := V) (G := G) (H := H) (f := f) (f' := f') h).hom.app N) := by
  sorry
