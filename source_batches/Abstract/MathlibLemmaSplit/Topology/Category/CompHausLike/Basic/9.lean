import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.of_eq_iff {P : TopCat.{u} → Prop}
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y] :
    CompHausLike.of P X = CompHausLike.of P Y ↔
      Nonempty (Homeomorph X Y) := by
  -- equality of bundled compact Hausdorff spaces ↔ existence of a homeomorphism
  sorry
