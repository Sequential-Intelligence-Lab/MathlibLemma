import Mathlib

/-- A finite coproduct of connected objects with non-empty fibers has non-empty fiber. -/
lemma fiberFunctor_nonempty_of_coprod
    {C : Type u} [Category C] [HasCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C)
    (hX : ∀ i, Nonempty (F.obj (X i))) :
    Nonempty (F.obj (∐ X)) := by
  sorry
