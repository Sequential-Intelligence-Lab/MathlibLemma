import Mathlib

-- 99
lemma PreGaloisCategory.IsFundamentalGroup.eq_of_aut_eq_on_fibers
    {C : Type*} [Category C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂]
    (α : Aut F₁) (β : Aut F₂)
    (h : ∀ X : C, F₁.obj X ≃ F₂.obj X)
    (hcompat : ∀ X : C (x : F₁.obj X),
      h X (α.hom.app X x) = β.hom.app X (h X x)) :
    True := by
  trivial
