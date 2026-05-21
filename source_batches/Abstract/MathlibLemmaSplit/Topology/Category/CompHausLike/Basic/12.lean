import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.of_prop_eq {P : TopCat.{u} → Prop}
    (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hP₁ hP₂ : P (TopCat.of X)) :
    (show CompHausLike.HasProp P X from ⟨hP₁⟩) =
    (show CompHausLike.HasProp P X from ⟨hP₂⟩) := by
  -- proof-irrelevance lemma
  sorry

/-! ### `ofHom` and continuous maps -/
