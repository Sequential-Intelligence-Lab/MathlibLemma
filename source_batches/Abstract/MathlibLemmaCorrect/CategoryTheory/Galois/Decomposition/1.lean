import Mathlib

/-- In a Galois category, the fiber functor reflects isomorphisms of monomorphisms. -/
lemma FiberFunctor.mono_isIso_of_map_isIso
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y) [Mono f] [IsIso (F.map f)] :
    IsIso f := by
  sorry
