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
lemma fiber_factorization_unique_up_to_iso
    {R S : 𝒮} {a : 𝒳} {b : HasFibers.Fib (p:=p) R}
    (ha : p.obj a = S) (f : R ⟶ S)
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ]
    {b₁ b₂ : HasFibers.Fib (p:=p) R}
    {τ₁ : b ⟶ b₁} {τ₂ : b ⟶ b₂}
    {ψ₁ : (HasFibers.ι (p:=p) R).obj b₁ ⟶ a}
    {ψ₂ : (HasFibers.ι (p:=p) R).obj b₂ ⟶ a}
    (hψ₁ : CategoryTheory.IsStronglyCartesian p f ψ₁)
    (hψ₂ : CategoryTheory.IsStronglyCartesian p f ψ₂)
    (fac₁ : (HasFibers.ι (p:=p) R).map τ₁ ≫ ψ₁ = φ)
    (fac₂ : (HasFibers.ι (p:=p) R).map τ₂ ≫ ψ₂ = φ) :
    ∃! (α : b₁ ⟶ b₂),
      (HasFibers.ι (p:=p) R).map α ≫ ψ₂ = ψ₁ := by
  sorry

end HasFibers
