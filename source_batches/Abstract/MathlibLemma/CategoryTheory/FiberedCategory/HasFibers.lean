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

lemma ι_comp_eq_const (S : 𝒮) :
    (HasFibers.ι (p:=p) S) ⋙ p = (Functor.const (HasFibers.Fib (p:=p) S)).obj S := by
  simpa using (HasFibers.comp_const (p:=p) S)

lemma ι_obj_base (S : 𝒮) (x : HasFibers.Fib (p:=p) S) :
    p.obj ((HasFibers.ι (p:=p) S).obj x) = S := by
  sorry

lemma ι_map_base {S : 𝒮} {x y : HasFibers.Fib (p:=p) S} (f : x ⟶ y) :
    p.map ((HasFibers.ι (p:=p) S).map f) = 𝟙 S := by
  sorry

lemma ι_faithful (S : 𝒮) :
    Functor.Faithful (HasFibers.ι (p:=p) S) := by
  sorry

lemma ι_reflects_isIso (S : 𝒮) :
    FunLike.Reflects (fun f => IsIso f)
      (fun f => IsIso ((HasFibers.ι (p:=p) S).map f)) := by
  sorry

lemma ι_map_injective {S : 𝒮} {x y : HasFibers.Fib (p:=p) S} :
    Function.Injective fun f : x ⟶ y =>
      (HasFibers.ι (p:=p) S).map f := by
  sorry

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

lemma inducedFunctor_ι_comp :
    HasFibers.ι (p:=p) S =
      (inducedFunctor (p:=p) S) ⋙ CategoryTheory.fiberInclusion := by
  sorry

lemma inducedFunctor_obj_base
    (x : HasFibers.Fib (p:=p) S) :
    (inducedFunctor (p:=p) S).obj x =
      CategoryTheory.Fiber.mk (by
        have := ι_obj_base (p:=p) S x
        simpa using this) := by
  sorry

/-! ## Lemmas about `projMap`-/

variable {p} [HasFibers p]

lemma projMap_id {S : 𝒮} {x : HasFibers.Fib (p:=p) S} :
    HasFibers.projMap (p:=p)
      (φ := 𝟙 ((HasFibers.ι (p:=p) S).obj x)) = 𝟙 S := by
  sorry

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

lemma projMap_eq_id_of_fiber {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (f : a ⟶ b) :
    HasFibers.projMap (p:=p) (φ := (HasFibers.ι (p:=p) S).map f) = 𝟙 S := by
  sorry

lemma projMap_mk_hom {R S : 𝒮}
    {a : HasFibers.Fib (p:=p) R} {b : HasFibers.Fib (p:=p) S}
    (φ : (HasFibers.ι (p:=p) R).obj a ⟶ (HasFibers.ι (p:=p) S).obj b)
    [CategoryTheory.IsHomLift p
      (HasFibers.projMap (p:=p) (φ := φ)) φ] :
    HasFibers.projMap (p:=p)
      (φ := (HasFibers.ι (p:=p) R).map
        (HasFibers.Fib.homMk (p:=p) (S:=R) φ)) =
      HasFibers.projMap (p:=p) (φ := φ) := by
  sorry

/-! ## Lemmas about `Fib.homMk` and `Fib.isoMk` -/

lemma Fib.homMk_comp {S : 𝒮}
    {a b c : HasFibers.Fib (p:=p) S}
    (f : (HasFibers.ι (p:=p) S).obj a ⟶ (HasFibers.ι (p:=p) S).obj b)
    (g : (HasFibers.ι (p:=p) S).obj b ⟶ (HasFibers.ι (p:=p) S).obj c)
    [CategoryTheory.IsHomLift p (𝟙 S) f]
    [CategoryTheory.IsHomLift p (𝟙 S) g] :
    HasFibers.Fib.homMk (p:=p) (S:=S) (φ := f ≫ g) =
      HasFibers.Fib.homMk (p:=p) (S:=S) (φ := f) ≫
        HasFibers.Fib.homMk (p:=p) (S:=S) (φ := g) := by
  sorry

lemma Fib.homMk_id {S : 𝒮}
    (a : HasFibers.Fib (p:=p) S) :
    HasFibers.Fib.homMk (p:=p) (S:=S)
      (φ := 𝟙 ((HasFibers.ι (p:=p) S).obj a)) =
      𝟙 a := by
  sorry

lemma Fib.homMk_injective {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S} :
    Function.Injective fun (f :
      ((HasFibers.ι (p:=p) S).obj a ⟶
       (HasFibers.ι (p:=p) S).obj b)) =>
      HasFibers.Fib.homMk (p:=p) (S:=S) (φ := f) := by
  sorry

lemma Fib.isoMk_hom {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (Φ : (HasFibers.ι (p:=p) S).obj a ≅
         (HasFibers.ι (p:=p) S).obj b)
    (hΦ : CategoryTheory.IsHomLift p (𝟙 S) Φ.hom) :
    (HasFibers.Fib.isoMk (p:=p) (S:=S) Φ hΦ).hom =
      HasFibers.Fib.homMk (p:=p) (S:=S) (φ := Φ.hom) := by
  sorry

lemma Fib.isoMk_inv {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (Φ : (HasFibers.ι (p:=p) S).obj a ≅
         (HasFibers.ι (p:=p) S).obj b)
    (hΦ : CategoryTheory.IsHomLift p (𝟙 S) Φ.hom) :
    (HasFibers.Fib.isoMk (p:=p) (S:=S) Φ hΦ).inv =
      HasFibers.Fib.homMk (p:=p) (S:=S) (φ := Φ.inv) := by
  sorry

lemma Fib.isoMk_comp {S : 𝒮}
    {a b c : HasFibers.Fib (p:=p) S}
    (Φ₁ : (HasFibers.ι (p:=p) S).obj a ≅
          (HasFibers.ι (p:=p) S).obj b)
    (Φ₂ : (HasFibers.ι (p:=p) S).obj b ≅
          (HasFibers.ι (p:=p) S).obj c)
    (h₁ : CategoryTheory.IsHomLift p (𝟙 S) Φ₁.hom)
    (h₂ : CategoryTheory.IsHomLift p (𝟙 S) Φ₂.hom) :
    HasFibers.Fib.isoMk (p:=p) (S:=S) (Φ₁ ≪≫ Φ₂)
        (by
          -- placeholder for combined IsHomLift, nontrivial
          sorry)
      =
    HasFibers.Fib.isoMk (p:=p) (S:=S) Φ₁ h₁ ≪≫
      HasFibers.Fib.isoMk (p:=p) (S:=S) Φ₂ h₂ := by
  sorry

lemma Fib.isoMk_symm {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (Φ : (HasFibers.ι (p:=p) S).obj a ≅
         (HasFibers.ι (p:=p) S).obj b)
    (hΦ : CategoryTheory.IsHomLift p (𝟙 S) Φ.hom) :
    HasFibers.Fib.isoMk (p:=p) (S:=S) Φ.symm
        (by
          -- placeholder for IsHomLift of inverse
          sorry)
      =
    (HasFibers.Fib.isoMk (p:=p) (S:=S) Φ hΦ).symm := by
  sorry

/-! ## Lemmas about `Fib.mk` and `Fib.mkIsoSelf` -/

noncomputable def Fib.mk
    {S : 𝒮} {a : 𝒳} (ha : p.obj a = S) :
    HasFibers.Fib (p:=p) S := by
  classical
  exact
    Functor.objPreimage
      (HasFibers.inducedFunctor (p:=p) S)
      (CategoryTheory.Fiber.mk ha)

lemma Fib.mk_base {S : 𝒮} {a : 𝒳}
    (ha : p.obj a = S) :
    p.obj ((HasFibers.ι (p:=p) S).obj
      (HasFibers.Fib.mk (p:=p) ha)) = S := by
  sorry

noncomputable def Fib.mkIsoSelf
    {S : 𝒮} {a : 𝒳} (ha : p.obj a = S) :
    (HasFibers.ι (p:=p) S).obj (HasFibers.Fib.mk (p:=p) ha) ≅ a := by
  classical
  exact
    CategoryTheory.fiberInclusion.mapIso
      (Functor.objObjPreimageIso
        (HasFibers.inducedFunctor (p:=p) S)
        (CategoryTheory.Fiber.mk ha))

lemma Fib.mkIsoSelf_hom_base
    {S : 𝒮} {a : 𝒳} (ha : p.obj a = S) :
    p.map (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) ha).hom =
      𝟙 S := by
  sorry

lemma Fib.mkIsoSelf_inv_base
    {S : 𝒮} {a : 𝒳} (ha : p.obj a = S) :
    p.map (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) ha).inv =
      𝟙 S := by
  sorry

lemma Fib.mkIsoSelf_isIso
    {S : 𝒮} {a : 𝒳} (ha : p.obj a = S) :
    IsIso (HasFibers.Fib.mkIsoSelf (p:=p) (S:=S) ha).hom := by
  sorry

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

lemma pullbackMap_isCartesian
    {R S : 𝒮} {a : 𝒳} (f : R ⟶ S) (ha : p.obj a = S) :
    CategoryTheory.IsCartesian p f
      (HasFibers.pullbackMap (p:=p) (R:=R) (S:=S) f ha) := by
  sorry

lemma pullbackMap_isHomLift
    {R S : 𝒮} {a : 𝒳} (f : R ⟶ S) (ha : p.obj a = S) :
    CategoryTheory.IsHomLift p f
      (HasFibers.pullbackMap (p:=p) (R:=R) (S:=S) f ha) := by
  sorry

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

lemma inducedMap_fac
    {R S : 𝒮} {a : 𝒳}
    {b b' : HasFibers.Fib (p:=p) R}
    (f : R ⟶ S)
    (ψ : (HasFibers.ι (p:=p) R).obj b' ⟶ a)
    [CategoryTheory.IsCartesian p f ψ]
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ] :
    (HasFibers.ι (p:=p) R).map
        (HasFibers.inducedMap (p:=p) (R:=R) (S:=S)
          (a:=a) (b:=b) (b':=b') f ψ φ)
      ≫ ψ = φ := by
  sorry

lemma inducedMap_base_id
    {R S : 𝒮} {a : 𝒳}
    {b b' : HasFibers.Fib (p:=p) R}
    (f : R ⟶ S)
    (ψ : (HasFibers.ι (p:=p) R).obj b' ⟶ a)
    [CategoryTheory.IsCartesian p f ψ]
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ] :
    p.map
      ((HasFibers.ι (p:=p) R).map
        (HasFibers.inducedMap (p:=p) (R:=R) (S:=S)
          (a:=a) (b:=b) (b':=b') f ψ φ)) = 𝟙 R := by
  sorry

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

lemma fiber_factorization_exists
    {R S : 𝒮} {a : 𝒳} {b : HasFibers.Fib (p:=p) R}
    (ha : p.obj a = S) (f : R ⟶ S)
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ] :
    ∃ (b' : HasFibers.Fib (p:=p) R)
      (τ : b ⟶ b')
      (ψ : (HasFibers.ι (p:=p) R).obj b' ⟶ a),
      CategoryTheory.IsStronglyCartesian p f ψ ∧
        (HasFibers.ι (p:=p) R).map τ ≫ ψ = φ := by
  sorry

lemma fiber_factorization_domain_base
    {R S : 𝒮} {a : 𝒳} {b : HasFibers.Fib (p:=p) R}
    (ha : p.obj a = S) (f : R ⟶ S)
    (φ : (HasFibers.ι (p:=p) R).obj b ⟶ a)
    [CategoryTheory.IsHomLift p f φ] :
    ∀ {b' : HasFibers.Fib (p:=p) R}
      (τ : b ⟶ b')
      (ψ : (HasFibers.ι (p:=p) R).obj b' ⟶ a),
      CategoryTheory.IsStronglyCartesian p f ψ →
      (HasFibers.ι (p:=p) R).map τ ≫ ψ = φ →
      p.obj ((HasFibers.ι (p:=p) R).obj b') = R := by
  sorry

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

lemma HasFibers_of_comp
    (q : 𝒴 ⥤ 𝒳) [HasFibers p] [HasFibers (q ⋙ p)] :
    True := by
  -- placeholder for nontrivial comparison of fibers of `p` and `q ⋙ p`
  sorry

lemma HasFibers_change_of_base
    (F : 𝒮 ⥤ 𝒮) [HasFibers p] [HasFibers (p ⋙ F)] :
    True := by
  -- placeholder for a nontrivial lemma relating fibers after base change
  sorry

/-! ## Opposite category behavior -/

lemma HasFibers_op_of_HasFibers
    [HasFibers p] :
    HasFibers (p.rightOp) := by
  -- constructing fibers for the right-op functor is nontrivial
  sorry

lemma HasFibers_unop_of_HasFibers
    [HasFibers (p.rightOp)] :
    HasFibers p := by
  -- similarly nontrivial
  sorry

/-! ## Compatibility with products of categories -/

variable {𝒮' : Type u₁} {𝒳' : Type u₂}
variable [Category.{v₁} 𝒮'] [Category.{v₂} 𝒳']

lemma HasFibers_prod
    (p₁ : 𝒳 ⥤ 𝒮)
    (p₂ : 𝒳' ⥤ 𝒮')
    [HasFibers p₁] [HasFibers p₂] :
    HasFibers (p₁.prodMap p₂) := by
  -- building fibers of the product projection via product of given fibers
  sorry

/-! ## Interaction with limits and pullbacks in the base -/

variable {p}

lemma fiber_pullback_along
    {R S T : 𝒮} (f : R ⟶ T) (g : S ⟶ T)
    [HasFibers p] :
    True := by
  -- placeholder for lemmas about fibers over pullbacks in the base
  sorry

lemma fiber_product_base
    {S₁ S₂ : 𝒮} :
    True := by
  -- placeholder for lemmas about fibers over products in the base category
  sorry

/-! ## Misc structural / coherence lemmas -/

lemma ι_preserves_isIso
    {S : 𝒮}
    {x y : HasFibers.Fib (p:=p) S}
    (f : x ⟶ y)
    [IsIso f] :
    IsIso ((HasFibers.ι (p:=p) S).map f) := by
  sorry

lemma ι_reflects_mono
    {S : 𝒮}
    {x y : HasFibers.Fib (p:=p) S}
    (f : x ⟶ y)
    (hf : Mono ((HasFibers.ι (p:=p) S).map f)) :
    Mono f := by
  sorry

lemma ι_reflects_epi
    {S : 𝒮}
    {x y : HasFibers.Fib (p:=p) S}
    (f : x ⟶ y)
    (hf : Epi ((HasFibers.ι (p:=p) S).map f)) :
    Epi f := by
  sorry

lemma Fib_homMk_reflects_mono
    {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (φ : (HasFibers.ι (p:=p) S).obj a ⟶
         (HasFibers.ι (p:=p) S).obj b)
    [CategoryTheory.IsHomLift p (𝟙 S) φ]
    (hφ : Mono φ) :
    Mono (HasFibers.Fib.homMk (p:=p) (S:=S) (φ := φ)) := by
  sorry

lemma Fib_homMk_reflects_epi
    {S : 𝒮}
    {a b : HasFibers.Fib (p:=p) S}
    (φ : (HasFibers.ι (p:=p) S).obj a ⟶
         (HasFibers.ι (p:=p) S).obj b)
    [CategoryTheory.IsHomLift p (𝟙 S) φ]
    (hφ : Epi φ) :
    Epi (HasFibers.Fib.homMk (p:=p) (S:=S) (φ := φ)) := by
  sorry

end HasFibers