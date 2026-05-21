import Mathlib

/-- A morphism in a Galois category whose fiber map is constant is not mono unless trivial. -/
lemma not_mono_of_constant_fiber_map
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y)
    (hf : ∀ x y, (F.map f) x = (F.map f) y)
    (hX : Nonempty (F.obj X)) (hY : Nonempty (F.obj Y)) :
    (¬ Mono f) ∨ IsInitial X := by
  sorry
