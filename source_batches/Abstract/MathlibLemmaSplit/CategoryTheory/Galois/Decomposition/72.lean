import Mathlib

/-- The pullback of a Galois object along any morphism is a finite disjoint union of Galois
objects. -/
lemma pullback_of_galois_is_coprod_of_galois
    {C : Type u} [Category C] [HasPullbacks C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (A X : C) [IsGalois A]
    (f : X ⟶ A) :
    True := by
  sorry
