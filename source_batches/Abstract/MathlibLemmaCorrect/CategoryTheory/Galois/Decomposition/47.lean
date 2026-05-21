import Mathlib

/-- Any endomorphism of a Galois object with trivial effect on its fiber is the identity. -/
lemma galois_end_eq_id_of_fiber_trivial
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    {A : C} [IsGalois A]
    (f : A ⟶ A)
    (hf : ∀ a, F.map f a = a) :
    f = 𝟙 A := by
  sorry
