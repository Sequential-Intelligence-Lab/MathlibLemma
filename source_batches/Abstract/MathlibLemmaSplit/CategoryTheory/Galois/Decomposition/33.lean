import Mathlib

/-- The fiber of a Galois object is a transitive set under its automorphism group action. -/
lemma fiber_transitive_action_of_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (A : C) [IsGalois A] :
    ∀ x y : F.obj A, ∃ φ : Aut A, (F.map φ.hom) x = y := by
  sorry
