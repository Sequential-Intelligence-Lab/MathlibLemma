import Mathlib

/-- In a Galois category, a morphism with surjective fiber map is epi. -/
lemma FiberFunctor.epi_of_surjective
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y)
    (hf : Function.Surjective (fun x => (F.map f) x)) :
    Epi f := by
  sorry
