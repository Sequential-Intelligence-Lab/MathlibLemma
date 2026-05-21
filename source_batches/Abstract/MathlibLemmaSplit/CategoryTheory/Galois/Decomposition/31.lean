import Mathlib

/-- If two morphisms from a Galois object agree on a single fiber element, then they are equal. -/
lemma hom_eq_of_eval_eq_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {A X : C} [IsGalois A]
    (a : F.obj A)
    (f g : A ⟶ X)
    (h : F.map f a = F.map g a) :
    f = g := by
  sorry
