import Mathlib

/-- A natural transformation between two fiber functors on a Galois category that is surjective
on each object is an epimorphism in the functor category. -/
lemma natTrans_epi_of_pointwise_surjective
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G)
    (hη : ∀ X, Function.Surjective (η.app X)) :
    CategoryTheory.Epi η := by
  sorry
