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
lemma projMap_comp {R S T : 𝒮}
    {a : HasFibers.Fib (p:=p) R}
    {b : HasFibers.Fib (p:=p) S}
    {c : HasFibers.Fib (p:=p) T}
    (f : (HasFibers.ι (p:=p) R).obj a ⟶ (HasFibers.ι (p:=p) S).obj b)
    (g : (HasFibers.ι (p:=p) S).obj b ⟶ (HasFibers.ι (p:=p) T).obj c) :
    HasFibers.projMap (p:=p) (φ := f ≫ g) =
      HasFibers.projMap (p:=p) (φ := f) ≫
        HasFibers.projMap (p:=p) (φ := g) := by
  sorry

end HasFibers
