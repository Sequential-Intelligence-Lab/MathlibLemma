import Mathlib

/-- A connected object in a Galois category has no non-trivial idempotent endomorphisms. -/
lemma connected_end_idempotent_trivial
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    (e : X ⟶ X) (he : e ≫ e = e) :
    e = 𝟙 X ∨ e = 0 := by
  sorry
