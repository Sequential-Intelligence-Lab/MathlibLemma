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
lemma inducedMap_unique
    {R S : 𝒮} {a : 𝒳}
    {b b' : HasFibers.Fib (p:=p) R}
    (f : R ⟶ S)
    (ψ : (HasFibers.ι (p:=p) R).obj b' ⟶ a)
    [CategoryTheory.IsCartesian p f ψ]
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ]
    (τ : b ⟶ b')
    (hτ : (HasFibers.ι (p:=p) R).map τ ≫ ψ = φ) :
    τ =
      HasFibers.inducedMap (p:=p) (R:=R) (S:=S)
        (a:=a) (b:=b) (b':=b') f ψ φ := by
  sorry

/-! ## Fiber factorization lemmas -/

variable [CategoryTheory.IsFibered p]

end HasFibers
