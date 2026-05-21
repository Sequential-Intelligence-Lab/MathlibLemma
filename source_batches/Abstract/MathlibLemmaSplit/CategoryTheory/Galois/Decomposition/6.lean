import Mathlib

/-- A connected object in a Galois category cannot have a fiber with more than one
connected component under a group action. -/
lemma FiberFunctor.connected_fiber_orbit_unique
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (X : C) [IsConnected X] (G : Type v) [Group G]
    (ρ : G →* (F.obj X ≃ F.obj X)) :
    ∀ x y : F.obj X, (∃ g, ρ g x = y) → (∀ g, ρ g x = x → g = 1) → x = y := by
  sorry
