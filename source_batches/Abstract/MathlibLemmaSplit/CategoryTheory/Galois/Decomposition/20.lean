import Mathlib

/-- In a Galois category, the fiber functor sends connected components to connected subtypes. -/
lemma fiberFunctor_connectedSubtype
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (i : Y ⟶ X) [IsConnected Y] [Mono i] :
    -- schematic: asserting the corresponding image in F.obj X is a connected finite type
    True := by
  sorry
