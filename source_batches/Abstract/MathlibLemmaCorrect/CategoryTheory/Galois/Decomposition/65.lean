import Mathlib

/-- A morphism between connected objects in a Galois category that is bijective on fibers
is an isomorphism. -/
lemma isIso_of_bijective_fiber_on_connected
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {X Y : C} [IsConnected X] [IsConnected Y]
    (f : X ⟶ Y)
    (hbij : Function.Bijective (fun x => φ.map f x)) :
    IsIso f := by
  sorry
