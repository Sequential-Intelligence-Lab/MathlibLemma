import Mathlib

/-- A morphism in a Galois category whose induced map on fibers is injective and which factors
through a connected object is mono. -/
lemma mono_of_injective_fiber_and_connected_factor
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) [IsConnected Z]
    (hfg : f ≫ g = 0)
    (hinj : Function.Injective (fun x => φ.map f x)) :
    Mono f := by
  sorry
