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
lemma fiber_factorization_comp
    {Q R S : 𝒮} {a : 𝒳}
    {b : HasFibers.Fib (p:=p) Q}
    (f₁ : Q ⟶ R) (f₂ : R ⟶ S)
    (hf : p.obj a = S)
    (φ : (HasFibers.ι (p:=p) Q).obj b ⟶ a)
    [CategoryTheory.IsHomLift p (f₁ ≫ f₂) φ] :
    ∃ (c : HasFibers.Fib (p:=p) R)
      (d : HasFibers.Fib (p:=p) Q)
      (τ₁ : b ⟶ d) (τ₂ : d ⟶ c)
      (ψ₁ : (HasFibers.ι (p:=p) Q).obj d ⟶ a)
      (ψ₂ : (HasFibers.ι (p:=p) R).obj c ⟶ a),
      CategoryTheory.IsStronglyCartesian p f₁ ψ₁ ∧
      CategoryTheory.IsStronglyCartesian p f₂ ψ₂ ∧
      (HasFibers.ι (p:=p) Q).map τ₁ ≫ ψ₁ =
        (HasFibers.ι (p:=p) Q).map τ₂ ≫ ψ₂ ∧
      (HasFibers.ι (p:=p) Q).map (τ₁ ≫ τ₂) ≫ ψ₂ = φ := by
  sorry

/-! ## Interaction with functor composition and change of base -/

variable {𝒴 : Type u₃} [Category.{v₃} 𝒴]

end HasFibers
