import Mathlib

/-- In a Galois category, the fiber functor reflects epimorphisms. -/
lemma FiberFunctor.reflect_epi
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y) [Epi (F.map f)] :
    Epi f := by
  sorry
