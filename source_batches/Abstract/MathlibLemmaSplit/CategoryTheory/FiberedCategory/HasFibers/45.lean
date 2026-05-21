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
lemma Fib_homMk_reflects_mono
    {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (φ : (HasFibers.ι (p:=p) S).obj a ⟶
         (HasFibers.ι (p:=p) S).obj b)
    [CategoryTheory.IsHomLift p (𝟙 S) φ]
    (hφ : Mono φ) :
    Mono (HasFibers.Fib.homMk (p:=p) (S:=S) (φ := φ)) := by
  sorry

end HasFibers
