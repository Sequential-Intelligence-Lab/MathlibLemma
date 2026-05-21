import Mathlib

lemma Action.trivial_iso_of_isTerminal {V : Type*} [Category V]
    {G : Type*} [Monoid G] {X : V} [IsTerminal X] :
    Nonempty (Action.trivial (V := V) G X ≅ Action.trivial (V := V) G X) := by
  sorry
