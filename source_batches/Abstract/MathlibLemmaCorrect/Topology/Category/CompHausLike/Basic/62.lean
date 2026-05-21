import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.closedEmbedding_of_injective_closed
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y)
    (hf : Function.Injective f)
    (hC : ∀ C, IsClosed C → IsClosed (f '' C)) :
    ClosedEmbedding f := by
  sorry

/-! ### More category-theoretic lemmas -/
