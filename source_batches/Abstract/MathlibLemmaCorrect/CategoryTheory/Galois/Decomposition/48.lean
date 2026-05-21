import Mathlib

/-- A morphism between Galois objects is an isomorphism if it induces a bijection on fibers
and an isomorphism on automorphism groups. -/
lemma galois_isIso_of_fiber_bijective_and_autIso
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φ]
    {A B : C} [IsGalois A] [IsGalois B]
    (f : A ⟶ B)
    (hf : Function.Bijective (fun a => φ.map f a))
    (hAut : Aut A ≃ Aut B) :
    IsIso f := by
  sorry
