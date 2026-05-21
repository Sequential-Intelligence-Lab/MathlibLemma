import Mathlib

/-- If two Galois objects representing the same fiber of `X` are given, then they are isomorphic. -/
lemma galois_representative_unique
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    (X : C)
    {A B : C} [IsGalois A] [IsGalois B]
    (a : F.obj A) (b : F.obj B)
    (hA : Function.Bijective (fun (f : A ⟶ X) ↦ F.map f a))
    (hB : Function.Bijective (fun (f : B ⟶ X) ↦ F.map f b)) :
    Nonempty (A ≅ B) := by
  sorry
