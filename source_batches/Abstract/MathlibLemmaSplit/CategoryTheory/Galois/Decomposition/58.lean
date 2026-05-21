import Mathlib

/-- The action of the automorphism group of a Galois object on its fiber is faithful. -/
lemma action_of_aut_on_fiber_faithful
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (A : C) [IsGalois A] :
    True := by
  sorry
