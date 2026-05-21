import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.ofHom_surjective_of_surjective
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    (f : C(X, Y)) (hf : Function.Surjective f) :
    ∃ g : (CompHausLike.of P X ⟶ CompHausLike.of P Y),
      (ConcreteCategory.hom g) = f := by
  sorry
