import Mathlib

/-- A connected object in a Galois category that admits a nontrivial endomorphism splitting
off a summand is isomorphic to a Galois object. -/
lemma connected_isGalois_of_idempotent_split
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    (e : X ⟶ X) (he : e ≫ e = e)
    (hsp : ∃ (Y : C) (i : Y ⟶ X) (p : X ⟶ Y),
      i ≫ p = e ∧ p ≫ i = 𝟙 Y) :
    ∃ (A : C) (i : A ⟶ X), IsGalois A ∧ Mono i := by
  sorry
