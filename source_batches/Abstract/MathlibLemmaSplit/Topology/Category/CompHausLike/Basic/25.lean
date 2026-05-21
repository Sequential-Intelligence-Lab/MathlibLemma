import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.epi_iff_closedEmbedding
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y) :
    Epi f ↔ Function.Surjective f := by
  -- placeholder for a fancier closed-embedding characterization
  sorry
