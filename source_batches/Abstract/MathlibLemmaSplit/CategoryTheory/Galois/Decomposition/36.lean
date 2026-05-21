import Mathlib

/-- A natural transformation between fiber functors which is pointwise injective on one Galois
object is a monomorphism of functors. -/
lemma natTrans_mono_of_injective_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G) {A : C} [IsGalois A]
    (hη : Function.Injective (η.app A)) :
    ∀ (X : C), Function.Injective (η.app X) := by
  sorry
