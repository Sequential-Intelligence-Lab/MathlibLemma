import Mathlib

lemma Action.resComp_naturality
    {V : Type*} [Category V]
    {G H K : Type*} [Monoid G] [Monoid H] [Monoid K]
    (f : G →* H) (g : H →* K)
    (M N : Action V K) (φ : M ⟶ N) :
    ((Action.resComp (V := V) f g).hom.app M) ≫
        (Action.res (V := V) (g.comp f)).map φ =
      ((Action.res (V := V) g).map ((Action.res (V := V) f).map φ)) ≫
        ((Action.resComp (V := V) f g).hom.app N) := by
  sorry
