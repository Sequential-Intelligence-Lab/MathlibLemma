import Mathlib

/-
Lemma ideas revolve around:

* `GroupAlgebra.average`: its algebraic properties, interaction with representations,
  tensor products, duals, subrepresentations, quotients.
* `Representation.invariants`: lattice properties, functoriality, compatibility with
  direct sums, tensor products, duals, restriction/induction, quotient representations,
  and categorical properties in `Rep` and `FDRep`.
* `linHom.invariantsEquivRepHom`: naturality, behavior under composition, etc.
* Interaction with other Mathlib structures: `LinearEquiv`, `Submodule`, `Subrepresentation`,
  categorical functors, adjunction properties, traces, characters (where available), etc.

All lemmas below are just statements with `sorry`. They are intended to be nontrivial
(i.e. not immediate from simp-like automation).
-/

universe u v w

variable {k : Type u} {G H : Type v} {V W X : Type w}

/-! ## Lemmas about `GroupAlgebra.average` -/

section Average

variable [CommSemiring k] [Group G] [Fintype G] [Invertible (Fintype.card G : k)]

open MonoidAlgebra GroupAlgebra

lemma average_eq_aeq_sum_of :
    GroupAlgebra.average k G =
      ⅟(Fintype.card G : k) • ∑ g : G, MonoidAlgebra.of k G g := by
  sorry

lemma average_apply_one (g : G) :
    (GroupAlgebra.average k G) g = ⅟(Fintype.card G : k) := by
  sorry

lemma average_support :
    (GroupAlgebra.average k G).support = Finset.univ := by
  sorry

lemma average_pow_two :
    (GroupAlgebra.average k G) * (GroupAlgebra.average k G)
      = GroupAlgebra.average k G := by
  sorry

lemma average_idempotent :
    IsIdempotentElem (GroupAlgebra.average k G) := by
  sorry

lemma average_comm (x : MonoidAlgebra k G) :
    (GroupAlgebra.average k G) * x = x * (GroupAlgebra.average k G) := by
  sorry

lemma average_center :
    GroupAlgebra.average k G ∈
      Subsemiring.center (MonoidAlgebra k G) := by
  sorry

lemma average_conj (g : G) :
    (MonoidAlgebra.of k G g) *
      GroupAlgebra.average k G *
      MonoidAlgebra.of k G g⁻¹ =
      GroupAlgebra.average k G := by
  sorry

lemma average_smul_average (a : k) :
    a • GroupAlgebra.average k G =
      (a : MonoidAlgebra k G) * GroupAlgebra.average k G := by
  sorry

lemma average_eq_of_isConj_invariant
    (x : MonoidAlgebra k G)
    (hx : ∀ g : G, (MonoidAlgebra.of k G g) * x
          = x * (MonoidAlgebra.of k G g)) :
    x * GroupAlgebra.average k G = GroupAlgebra.average k G * x := by
  sorry

lemma average_eq_iff_left_invariant
    (x : MonoidAlgebra k G) :
    x = GroupAlgebra.average k G
      ↔ (∀ g : G, (MonoidAlgebra.of k G g) * x = x) ∧
        (∑ g : G, x g) = Fintype.card G := by
  sorry

lemma average_action_eq_projection
    {V : Type w} [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    (ρ.asAlgebraHom (GroupAlgebra.average k G)).comp
      (ρ.asAlgebraHom (GroupAlgebra.average k G))
      = ρ.asAlgebraHom (GroupAlgebra.average k G) := by
  sorry

lemma average_nonntrivial
    [Nontrivial k] :
    GroupAlgebra.average k G ≠ 0 := by
  sorry

lemma average_sum_coeff :
    ∑ g : G, (GroupAlgebra.average k G) g = 1 := by
  sorry

lemma average_mul_of_subgroup
    {S : Subgroup G} [Fintype S] [Invertible (Fintype.card S : k)] :
    (SubsemiringClass.subtype (MonoidAlgebra k S) (fun _ => True)).subtype
      (GroupAlgebra.average k S) *
      GroupAlgebra.average k G
      = GroupAlgebra.average k G := by
  sorry

end Average

/-! ## Lemmas about `Representation.invariants` as a submodule -/

section InvariantsBasic

variable [CommSemiring k] [Group G]
variable [AddCommMonoid V] [Module k V]
variable (ρ : Representation k G V)

open Representation

lemma invariants_le_fixedBy (H : Subgroup G) :
    ρ.invariants ≤
      { v : V | ∀ g : H, ρ g v = v } := by
  sorry

lemma invariants_eq_iInf_fixedBy :
    ρ.invariants =
      ⨅ (H : Subgroup G), { v : V | ∀ g : H, ρ g v = v } := by
  sorry

lemma invariants_eq_bot_iff
    [IsEmpty G] :
    ρ.invariants = ⊥ ↔ (∀ v : V, (∀ g : G, ρ g v = v) → v = 0) := by
  sorry

lemma invariants_nontrivial_of_trivial_action
    (hρ : ∀ g : G, (ρ g : V →ₗ[k] V) = LinearMap.id) :
    ρ.invariants = ⊤ := by
  sorry

lemma invariants_mono
    {ρ₁ ρ₂ : Representation k G V}
    (h : ∀ g v, ρ₂ g v = ρ₁ g v) :
    ρ₂.invariants ≤ ρ₁.invariants := by
  sorry

lemma invariants_eq_of_pointwise
    {ρ₁ ρ₂ : Representation k G V}
    (h : ∀ g v, ρ₁ g v = ρ₂ g v) :
    ρ₁.invariants = ρ₂.invariants := by
  sorry

lemma invariants_subtype (S : Submodule k V) :
    (ρ.restrict S.subtype).invariants =
      { v : S | ∀ g : G, ρ g v = v } := by
  sorry

lemma invariants_bot (ρ : Representation k G V) :
    (0 : Submodule k V) ≤ ρ.invariants := by
  sorry

lemma invariants_subtype_inclusion
    (S T : Submodule k V) (hST : S ≤ T) :
    (ρ.restrict T.subtype).invariants.map
      (S.subtype.codRestrict T hST) ≤
      (ρ.restrict S.subtype).invariants := by
  sorry

lemma invariants_smul_closed
    (v : V) (hv : v ∈ ρ.invariants) (a : k) :
    a • v ∈ ρ.invariants := by
  sorry

lemma invariants_neg_closed
    [Ring k] (v : V) (hv : v ∈ ρ.invariants) :
    -v ∈ ρ.invariants := by
  sorry

lemma invariants_add_closed
    (v w : V) (hv : v ∈ ρ.invariants) (hw : w ∈ ρ.invariants) :
    v + w ∈ ρ.invariants := by
  sorry

lemma invariants_inter
    (ρ₁ : Representation k G V)
    (ρ₂ : Representation k G V) :
    (ρ₁.invariants ⊓ ρ₂.invariants : Submodule k V) ≤
      (fun g v => ρ₁ g (ρ₂ g v)).flip.invariants := by
  sorry

end InvariantsBasic

/-! ## Functoriality and maps between invariants -/

section InvariantsMaps

variable [CommRing k] [Group G]
variable [AddCommGroup V] [AddCommGroup W] [AddCommGroup X]
variable [Module k V] [Module k W] [Module k X]

open Representation

variable (ρV : Representation k G V)
variable (ρW : Representation k G W)
variable (ρX : Representation k G X)

lemma map_invariants
    (f : V →ₗ[k] W)
    (hf : ∀ g : G, f.comp (ρV g) = (ρW g).comp f) :
    ρV.invariants.map
      (f.codRestrict ρW.invariants (by
        intro v hv
        ext g
        specialize hv g
        -- nontrivial use of hf + hv
        sorry)) =
    (ρV.invariants ⊓ ρW.invariants.map (Submodule.subtype _)) := by
  sorry

lemma invariants_map_le
    (f : V →ₗ[k] W)
    (hf : ∀ g : G, f.comp (ρV g) = (ρW g).comp f) :
    ρV.invariants.map
      (f.codRestrict ρW.invariants (by
        intro v hv; sorry))
      ≤ ρW.invariants := by
  sorry

lemma invariants_lift
    (S : Submodule k V)
    (ρS : Representation k G S)
    (i : S →ₗ[k] V)
    (hi : ∀ g : G, ρV g ∘ₗ i = i ∘ₗ ρS g)
    (hker : i.ker ≤ ρS.invariants) :
    ρS.invariants ≃ₗ[k]
      ρV.invariants := by
  sorry

lemma invariants_ker_equiv
    (f : V →ₗ[k] W)
    (hf : ∀ g : G, f.comp (ρV g) = (ρW g).comp f) :
    (ρV.invariants ⊓ f.ker) ≃ₗ[k]
      (ρV.invariants.map
        (f.codRestrict ρW.invariants (by
          intro v hv; sorry))) := by
  sorry

lemma invariants_range_equiv
    (f : V →ₗ[k] W)
    (hf : ∀ g : G, f.comp (ρV g) = (ρW g).comp f) :
    (ρV.invariants.map
        (f.codRestrict ρW.invariants (by
          intro v hv; sorry))) ≃ₗ[k]
      (ρW.invariants ⊓ f.range) := by
  sorry

lemma invariants_comp_subtype
    (S : Submodule k V)
    (ρS : Representation k G S)
    (h : ∀ g : G, ρV g ∘ₗ S.subtype = S.subtype ∘ₗ ρS g) :
    (ρS.invariants.map S.subtype) ≤ ρV.invariants := by
  sorry

end InvariantsMaps

/-! ## Interactions with direct sums and tensor products -/

section InvariantsOps

variable [CommRing k] [Group G]
variable [AddCommGroup V] [AddCommGroup W] [AddCommGroup X]
variable [Module k V] [Module k W] [Module k X]

open Representation

variable (ρV : Representation k G V)
variable (ρW : Representation k G W)
variable (ρX : Representation k G X)

lemma invariants_prod
    (ρVW : Representation k G (V × W)) :
    ρVW.invariants ≃ₗ[k]
      (ρV.invariants × ρW.invariants) := by
  sorry

lemma invariants_coprod
    (ρVW : Representation k G (V ⊕ W)) :
    ρVW.invariants ≃ₗ[k]
      (ρV.invariants ⊕ ρW.invariants) := by
  sorry

lemma invariants_pi
    {ι : Type*} (ρi : ι → Representation k G V) :
    (Representation.pi ρi).invariants ≃ₗ[k]
      (∀ i, (ρi i).invariants) := by
  sorry

lemma invariants_tensor
    (ρVW : Representation k G (V ⊗[k] W))
    [Fintype G] [Invertible (Fintype.card G : k)] :
    ρVW.invariants ≃ₗ[k]
      LinearMap.range
        ((ρV.averageMap ⊗ₜ[k] ρW.averageMap)) := by
  sorry

lemma invariants_tensor_eq_tmul
    [Fintype G] [Invertible (Fintype.card G : k)]
    (v : ρV.invariants) (w : ρW.invariants) :
    (ρV ⊗ ρW).averageMap (v.1 ⊗ₜ w.1) = v.1 ⊗ₜ w.1 := by
  sorry

lemma invariants_directSum
    {ι : Type*} (ρi : ι → Representation k G V) :
    (Representation.directSum ρi).invariants ≃ₗ[k]
      ⨁ i, (ρi i).invariants := by
  sorry

end InvariantsOps

/-! ## Invariants and duals -/

section InvariantsDual

variable [CommRing k] [Group G]
variable [AddCommGroup V] [Module k V]
variable (ρ : Representation k G V)

lemma invariants_dual_submodule :
    (ρ.dual).invariants ≤
      (ρ.invariants.dual.restrict
        (ρ.dual).toLinearMap) := by
  sorry

lemma invariants_dual_equiv
    [Fintype V] [Module.Free k V] :
    (ρ.dual).invariants ≃ₗ[k]
      (ρ.invariants)ᗮ := by
  sorry

lemma invariants_annihilator_eq
    :
    (ρ.invariants)ᗮ =
      { φ : Module.Dual k V |
          ∀ g v, φ (ρ g v - v) = 0 } := by
  sorry

end InvariantsDual

/-! ## Average map as a projection -/

section AverageMap

variable [CommRing k] [Group G]
variable [AddCommGroup V] [Module k V]
variable (ρ : Representation k G V)
variable [Fintype G] [Invertible (Fintype.card G : k)]

open Representation

lemma averageMap_idem :
    ρ.averageMap.comp ρ.averageMap = ρ.averageMap := by
  sorry

lemma averageMap_range_eq_invariants :
    ρ.averageMap.range = ρ.invariants := by
  sorry

lemma averageMap_ker_eq
    (v : V) :
    v ∈ ρ.averageMap.ker ↔
      (∑ g : G, ρ g v) = 0 := by
  sorry

lemma averageMap_eq_id_iff
    :
    ρ.averageMap = LinearMap.id ↔
      ρ.invariants = ⊤ := by
  sorry

lemma averageMap_eq_zero_iff
    :
    ρ.averageMap = 0 ↔
      ρ.invariants = ⊥ := by
  sorry

lemma averageMap_comp_equivariant
    {W : Type*} [AddCommGroup W] [Module k W]
    (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, f.comp (ρ g) = (ρW g).comp f) :
    ρW.averageMap.comp f = f.comp ρ.averageMap := by
  sorry

lemma averageMap_trivial_representation
    (hρ : ρ.IsTrivial) :
    ρ.averageMap = LinearMap.id := by
  sorry

lemma averageMap_eq_zero_of_no_invariants
    (h : ρ.invariants = ⊥) :
    ρ.averageMap = 0 := by
  sorry

lemma averageMap_symm_of_isometry
    [IsROrC k] (h : ∀ g, (ρ g).Isometry) :
    ρ.averageMap.adjoint = ρ.averageMap := by
  sorry

end AverageMap

/-! ## Subgroup and quotient invariants -/

section SubgroupQuotient

variable [CommRing k] [Group G]
variable [AddCommGroup V] [Module k V]
variable (ρ : Representation k G V)

open Representation

variable (S : Subgroup G) [S.Normal]

lemma invariants_restrict_subtype_eq
    :
    (ρ.comp S.subtype).invariants =
      { v : V | ∀ s : S, ρ s v = v } := by
  sorry

lemma invariants_of_quotient_eq
    (ρq : Representation k (G ⧸ S) V)
    (hρ : ∀ (g : G) (v : V),
      ρ g v = ρq ⟦g⟧ v) :
    ρ.invariants = ρq.invariants := by
  sorry

lemma quotientToInvariants_invariants_trivial :
    ((ρ.quotientToInvariants S).comp (QuotientGroup.subtype S)).IsTrivial := by
  sorry

lemma quotientToInvariants_invariants_eq
    :
    (ρ.quotientToInvariants S).invariants =
      ρ.invariants := by
  sorry

lemma invariants_restrict_le_invariants :
    (ρ.comp S.subtype).invariants.map
      (Submodule.subtype _) ≤ ρ.invariants := by
  sorry

lemma invariants_subgroup_eq
    :
    (ρ.toInvariants S).invariants =
      (ρ.comp S.subtype).invariants := by
  sorry

end SubgroupQuotient

/-! ## Categorical lemmas in `Rep` and `FDRep` -/

section RepCat

open CategoryTheory Representation Rep FDRep

variable [CommRing k] [Group G]

lemma Rep.invariantsFunctor_faithful :
    (Rep.invariantsFunctor k G).Faithful := by
  sorry

lemma Rep.invariantsFunctor_reflectsIsIso :
    (Rep.invariantsFunctor k G).ReflectsIsomorphisms := by
  sorry

lemma Rep.invariantsAdjunction_unit_mono :
    Mono ((Rep.invariantsAdjunction k G).unit) := by
  sorry

lemma Rep.invariantsAdjunction_counit_epi :
    Epi ((Rep.invariantsAdjunction k G).counit) := by
  sorry

lemma Rep.trivialFunctor_preservesLimits :
    (Rep.trivialFunctor k G).PreservesLimits := by
  sorry

lemma Rep.invariantsFunctor_reflectsZeroMorphisms :
    (Rep.invariantsFunctor k G).ReflectsZeroMorphisms := by
  sorry

lemma Rep.invariantsFunctor_map_mono
    {X Y : Rep k G} (f : X ⟶ Y) [Mono f] :
    Mono ((Rep.invariantsFunctor k G).map f) := by
  sorry

lemma Rep.invariantsFunctor_map_epi
    {X Y : Rep k G} (f : X ⟶ Y) [Epi f] :
    Epi ((Rep.invariantsFunctor k G).map f) := by
  sorry

lemma Rep.quotientToInvariantsFunctor_preservesZeroMorphisms
    (S : Subgroup G) [S.Normal] :
    (Rep.quotientToInvariantsFunctor (k := k) (G := G) S).PreservesZeroMorphisms := by
  sorry

lemma Rep.quotientToInvariantsFunctor_additive
    (S : Subgroup G) [S.Normal] :
    (Rep.quotientToInvariantsFunctor (k := k) (G := G) S).Additive := by
  sorry

lemma FDRep.invariantsEquivFDRepHom_natural
    {X Y Z : FDRep k G}
    (f : X ⟶ Y) (g : Y ⟶ Z) :
    (linHom.invariantsEquivFDRepHom X Z).symm (g ≫ f) =
      (linHom.invariantsEquivFDRepHom Y Z).symm g ∘ₗ
      (linHom.invariantsEquivFDRepHom X Y).symm f := by
  sorry

lemma FDRep.invariantsEquivFDRepHom_injective
    (X Y : FDRep k G) :
    Function.Injective (linHom.invariantsEquivFDRepHom X Y) := by
  sorry

lemma FDRep.invariantsEquivFDRepHom_surjective
    (X Y : FDRep k G) :
    Function.Surjective (linHom.invariantsEquivFDRepHom X Y) := by
  sorry

end RepCat

/-! ## Lemmas about `linHom.invariantsEquivRepHom` -/

section LinHom

open CategoryTheory Representation linHom

variable [CommRing k] [Group G]

variable {X Y Z : Rep k G}

lemma linHom_invariantsEquivRepHom_natural_left
    (f : X ⟶ Y) :
    (invariantsEquivRepHom X Z).symm ≪≫ₗ
      (invariantsEquivRepHom Y Z) =
    (invariantsEquivRepHom X Y).symm ⟦f⟧ := by
  sorry

lemma linHom_invariantsEquivRepHom_natural_right
    (g : Y ⟶ Z) :
    (invariantsEquivRepHom X Y).trans
      (invariantsEquivRepHom X Z) =
    (invariantsEquivRepHom Y Z).trans
      (invariantsEquivRepHom X Z) := by
  sorry

lemma linHom_mem_invariants_iff_comm'
    (f : X.V →ₗ[k] Y.V) :
    f ∈ (linHom X.ρ Y.ρ).invariants ↔
      ∀ g, f.comp (X.ρ g) = (Y.ρ g).comp f := by
  sorry

lemma linHom_invariants_equiv_hom_comp_left
    (f : X ⟶ Y) (Z : Rep k G) :
    (invariantsEquivRepHom X Z).symm f =
      (invariantsEquivRepHom Y Z).symm (f ≫ 𝟙 _) := by
  sorry

end LinHom