import Mathlib

/-- Automorphisms of a Galois object correspond bijectively to permutations of its fiber. -/
lemma auto_equiv_perm_fiber_of_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (A : C) [IsGalois A] :
    Nonempty (Aut A ≃ Equiv.Perm (F.obj A)) := by
  sorry
