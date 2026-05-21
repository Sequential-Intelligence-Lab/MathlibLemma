import Mathlib


universe v₃ u₃ v₂ u₂ v₁ u₁

open CategoryTheory

variable {𝒮 : Type u₁} {𝒳 : Type u₂} [Category.{v₁} 𝒮] [Category.{v₂} 𝒳]

variable (p : 𝒳 ⥤ 𝒮)

class HasFibers (p : 𝒳 ⥤ 𝒮) where
  Fib (S : 𝒮) : Type u₃
  category (S : 𝒮) : Category.{v₃} (Fib S) := by infer_instance
  ι (S : 𝒮) : Fib S ⥤ 𝒳
  comp_const (S : 𝒮) : ι S ⋙ p = (Functor.const (Fib S)).obj S
  equiv (S : 𝒮) :
    Functor.IsEquivalence
      (CategoryTheory.Fiber.inducedFunctor (comp_const S)) := by infer_instance

namespace HasFibers

attribute [instance] HasFibers.category

variable [HasFibers p]

/-! ## Basic naturality and structural lemmas for `ι` and `Fib` -/
lemma ι_obj_injective (S : 𝒮) :
    Function.Injective fun x : HasFibers.Fib (p:=p) S =>
      (HasFibers.ι (p:=p) S).obj x := by
  sorry

/-! ## Induced functor to the standard fiber and equivalence structure -/

variable (S : 𝒮)

def inducedFunctor :
    HasFibers.Fib (p:=p) S ⥤ CategoryTheory.Fiber p S :=
  CategoryTheory.Fiber.inducedFunctor (HasFibers.comp_const (p:=p) S)

instance : Functor.IsEquivalence (inducedFunctor (p:=p) S) :=
  HasFibers.equiv (p:=p) S

noncomputable def inducedEquivalence :
    HasFibers.Fib (p:=p) S ≌ CategoryTheory.Fiber p S := by
  classical
  obtain h := (HasFibers.equiv (p:=p) S)
  classical
  have h' : IsEquivalence (inducedFunctor (p:=p) S) := h
  exact (Functor.asEquivalence (inducedFunctor (p:=p) S))

end HasFibers
