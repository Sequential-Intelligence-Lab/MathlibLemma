import Mathlib

/-- A Galois object in a Galois category has trivial endomorphism ring (only automorphisms). -/
lemma galois_end_is_aut
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (A : C) [IsGalois A] :
    ∀ f : A ⟶ A, (∃ g : Aut A, g.hom = f) := by
  sorry
