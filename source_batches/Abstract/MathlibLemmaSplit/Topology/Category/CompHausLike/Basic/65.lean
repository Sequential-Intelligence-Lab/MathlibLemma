import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.epi_iff_isIso_of_mono
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf_mono : Mono f) :
    Epi f ↔ IsIso f := by
  sorry
