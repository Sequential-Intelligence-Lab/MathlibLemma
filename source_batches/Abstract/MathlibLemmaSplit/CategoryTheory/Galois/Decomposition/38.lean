import Mathlib

/-- A morphism between Galois objects is an isomorphism if the induced group homomorphism on
automorphism groups is an isomorphism. -/
lemma galois_isIso_of_aut_group_iso
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {A B : C} [IsGalois A] [IsGalois B]
    (f : A ⟶ B)
    (h : Aut A ≃ Aut B) :
    IsIso f := by
  sorry
