import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.comp_eq_comp_ofHom
    {P : TopCat.{u} → Prop}
    {X Y Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [CompactSpace Y] [CompactSpace Z]
    [T2Space X] [T2Space Y] [T2Space Z]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y] [CompHausLike.HasProp P Z]
    (f : C(X, Y)) (g : C(Y, Z)) :
    CompHausLike.ofHom P (g.comp f) =
      CompHausLike.ofHom P f ≫ CompHausLike.ofHom P g := by
  -- should match the existing lemma but specialized form
  sorry

/-! ### Functors `toCompHausLike` and `compHausLikeToTop` -/
