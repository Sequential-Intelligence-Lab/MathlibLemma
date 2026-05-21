import Mathlib

/-- A morphism from a connected object in a Galois category is determined by its effect on
a single fiber element (via a fiber functor). -/
lemma morphism_determined_by_single_fiber_point
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {X Y : C} [IsConnected X]
    (a : φ.obj X)
    (f g : X ⟶ Y)
    (h : φ.map f a = φ.map g a) :
    f = g := by
  sorry
