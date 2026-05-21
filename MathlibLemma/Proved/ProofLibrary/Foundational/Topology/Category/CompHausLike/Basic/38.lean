import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.const_injective
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) [Nonempty T] :
    Function.Injective (fun s : S => (CompHausLike.const (P := P) T (S := S) s)) := by
  classical
  intro s₁ s₂ h
  -- pick an element of `T` using `Nonempty T`
  have t : T := Classical.choice (inferInstance : Nonempty T)
  -- evaluate both sides of the equality of morphisms at `t`
  have ht := congrArg (fun f : T ⟶ S => f t) h
  -- constant maps evaluate to their constant value
  simpa [CompHausLike.const] using ht
