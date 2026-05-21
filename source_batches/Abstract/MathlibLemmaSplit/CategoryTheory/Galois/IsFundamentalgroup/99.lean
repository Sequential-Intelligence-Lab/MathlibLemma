import Mathlib

-- 100
lemma PreGaloisCategory.IsFundamentalGroup.functoriality_change_fiberFunctor
    {C : Type*} [Category C] [GaloisCategory C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂]
    (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F₁.obj X)]
    [∀ X, MulAction G (F₂.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F₁ G]
    (hcomp : ∀ X, F₁.obj X ≃ F₂.obj X)
    (hnat : ∀ (X Y) (f : X ⟶ Y),
      (fun x => hcomp Y (F₁.map f x)) =
      (fun x => F₂.map f (hcomp X x))) :
    PreGaloisCategory.IsFundamentalGroup F₂ G := by
  sorry
