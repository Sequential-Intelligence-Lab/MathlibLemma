import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.quotient_compactHausLike
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (r : X → X → Prop)
    [IsClosed (Quot.mk r ⁻¹' {x | True})] :
    ∃ Y : CompHausLike P, True := by
  -- placeholder for existence of quotients under some conditions
  sorry

/-! ### Miscellaneous interaction with `ContinuousMap`, `C(α, β)` -/
