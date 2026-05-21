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
lemma Fib.mkIsoSelf_naturality
    {S : 𝒮} {a b : 𝒳} (ha : p.obj a = S) (hb : p.obj b = S)
    (f : a ⟶ b) (hf : p.map f = 𝟙 S) :
    (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) ha).hom ≫ f =
      (HasFibers.ι (p:=p) S).map
        (HasFibers.Fib.homMk (p:=p) (S:=S)
          (φ := (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) ha).inv ≫ f ≫
                 (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) hb).hom))
        ≫ (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) hb).hom := by
  sorry

/-! ## Cartesian and pullback structure lemmas -/

variable [CategoryTheory.IsPreFibered p]

noncomputable def mkPullback
    {R S : 𝒮} {a : 𝒳} (f : R ⟶ S) (ha : p.obj a = S) :
    HasFibers.Fib (p:=p) R := by
  classical
  exact
    HasFibers.Fib.mk (p:=p)
      (S:=R) (a:=CategoryTheory.IsPreFibered.domain
        (p:=p) (f:=f) (φ:=CategoryTheory.IsPreFibered.pullbackMap
          (p:=p) (f:=f) ha))
      -- domain_eq not in scope; placeholder:
      -- this lemma is meant to be nontrivial
      -- requiring the equality between base objects
      sorry

noncomputable def pullbackMap
    {R S : 𝒮} {a : 𝒳} (f : R ⟶ S) (ha : p.obj a = S) :
    (HasFibers.ι (p:=p) R).obj (HasFibers.mkPullback (p:=p) (R:=R) (S:=S) f ha) ⟶ a := by
  classical
  -- placeholder for the composite via mkIsoSelf and IsPreFibered.pullbackMap
  sorry

end HasFibers
