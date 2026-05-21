import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.mono_iff_isIso_of_epi
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf_epi : Epi f) :
    Mono f ↔ IsIso f := by
  sorry

/-! ### Interaction with finite types, discrete topology, etc. -/
