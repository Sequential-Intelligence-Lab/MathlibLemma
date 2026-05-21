import Mathlib

/-- In a Galois category, a morphism with injective fiber map is mono. -/
lemma FiberFunctor.mono_of_injective
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y)
    (hf : Function.Injective (fun x => (F.map f) x)) :
    Mono f := by
  sorry
