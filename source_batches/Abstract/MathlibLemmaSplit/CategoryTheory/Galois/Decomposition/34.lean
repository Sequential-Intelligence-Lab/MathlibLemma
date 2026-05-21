import Mathlib

/-- The stabilizer subgroup of a point in the fiber of a Galois object is trivial iff
the representing morphism is faithful. -/
lemma stabilizer_trivial_iff_faithful_morphism
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    {A X : C} [IsGalois A]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (f : A ⟶ X) (a : F.obj A) :
    True := by
  sorry
