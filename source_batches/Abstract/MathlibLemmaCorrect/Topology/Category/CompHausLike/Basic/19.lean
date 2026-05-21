import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.toCompHausLike_comp
    {P P' P'' : TopCat.{u} → Prop}
    (h₁ : ∀ X : CompHausLike P, P X.toTop → P' X.toTop)
    (h₂ : ∀ X : CompHausLike P', P' X.toTop → P'' X.toTop) :
    CompHausLike.toCompHausLike h₁ ⋙
      CompHausLike.toCompHausLike h₂ =
      CompHausLike.toCompHausLike
        (fun X hp => h₂ _ (h₁ _ hp)) := by
  sorry
