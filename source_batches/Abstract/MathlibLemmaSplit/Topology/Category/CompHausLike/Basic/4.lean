import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.toTop_inj_iff {P : TopCat.{u} → Prop} {X Y : CompHausLike P} :
    (X : TopCat) = Y ↔ X = Y := by
  sorry

@[simp] lemma CompHausLike.coe_mk {P : TopCat.{u} → Prop}
    {X : TopCat} [CompactSpace X] [T2Space X] {hP : P X} :
    (({ toTop := X, is_compact := ‹_›, is_hausdorff := ‹_›, prop := hP } :
      CompHausLike P) : TopCat) = X := rfl

@[simp] lemma CompHausLike.coeSort_toTop {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    ((X.toTop : TopCat) : Type _) = (X : Type _) := rfl
