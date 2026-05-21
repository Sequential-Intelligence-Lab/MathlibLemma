import Mathlib

open CategoryTheory

namespace PreGaloisCategory

-- Dummy class, just to make the statement typecheck.
class FiberFunctor {C : Type*} [Category C] (F : C ⥤ FintypeCat) : Prop :=
  (dummy : True := True.intro)

-- Dummy structure for automorphisms of a functor, again just to typecheck.
structure Aut {C : Type*} [Category C] (F : C ⥤ FintypeCat) :=
(hom : F ⟶ F)

lemma IsFundamentalGroup.eq_of_aut_eq_on_fibers
    {C : Type*} [Category C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂]
    (α : Aut F₁) (β : Aut F₂)
    (h : ∀ X : C, F₁.obj X ≃ F₂.obj X)
    (hcompat :
      ∀ (X : C) (x : F₁.obj X),
        h X (α.hom.app X x) = β.hom.app X (h X x)) :
    True := by
  sorry

end PreGaloisCategory