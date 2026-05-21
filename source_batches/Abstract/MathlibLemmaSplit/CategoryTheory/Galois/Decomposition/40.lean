import Mathlib

/-- A Galois object in a Galois category is determined uniquely (up to isomorphism) by the
action of its automorphism group on its fiber. -/
lemma galois_obj_unique_of_fiber_action
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    {A B : C} [IsGalois A] [IsGalois B]
    (e : F.obj A ≃ F.obj B)
    (φA : Aut A →* Equiv.Perm (F.obj A))
    (φB : Aut B →* Equiv.Perm (F.obj B))
    (hcomp : ∀ g, e (φA g _) = φB (sorry : Aut B) (e _) ) :
    False := by
  sorry
