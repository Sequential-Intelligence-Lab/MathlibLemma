import Mathlib

/-- A morphism of Galois categories which is essentially surjective on Galois objects is an
equivalence. -/
lemma equivalence_of_essentially_surjective_on_galois
    {C D : Type u} [Category C] [Category D]
    [PreGaloisCategory.GaloisCategory C] [PreGaloisCategory.GaloisCategory D]
    (F : C ⥤ D)
    (hfull : Full F) (hfaith : Faithful F)
    (hG : ∀ (A : D) [IsGalois A], ∃ (B : C), Nonempty (F.obj B ≅ A)) :
    CategoryTheory.IsEquivalence F := by
  sorry
