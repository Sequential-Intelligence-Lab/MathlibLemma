import Mathlib

/-- A connected object in a Galois category has no non-trivial clopen subobjects. -/
lemma no_nontrivial_clopen_subobject_of_connected
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    (Y : Subobject X)
    (hY : ∃ (Z : C) (i : Z ⟶ X), Mono i ∧ IsIso (Subobject.ofSubobject Y ≫ i)) :
    Y = ⊤ ∨ Y = ⊥ := by
  sorry
