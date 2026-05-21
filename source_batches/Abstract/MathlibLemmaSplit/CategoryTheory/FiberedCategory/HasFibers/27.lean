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
lemma pullbackMap_comp_base
    {R S : 𝒮} {a : 𝒳} (f : R ⟶ S) (ha : p.obj a = S) :
    p.map (HasFibers.pullbackMap (p:=p) (R:=R) (S:=S) f ha) = f := by
  sorry

/-! ## Lemmas about `inducedMap` -/

noncomputable def inducedMap
    {R S : 𝒮} {a : 𝒳}
    {b b' : HasFibers.Fib (p:=p) R}
    (f : R ⟶ S)
    (ψ : (HasFibers.ι (p:=p) R).obj b' ⟶ a)
    [CategoryTheory.IsCartesian p f ψ]
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ] :
    b ⟶ b' := by
  classical
  exact
    HasFibers.Fib.homMk (p:=p) (S:=R)
      (φ := CategoryTheory.IsCartesian.map
        (p:=p) (f:=f) (ψ:=ψ) (φ:=φ))

end HasFibers
