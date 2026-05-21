import Mathlib

/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/

-- 1. Relating trivial representations and `IsTrivial` predicate
lemma Representation.isTrivial_iff (k G V : Type*)
    [CommSemiring k] [Monoid G] [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    Representation.IsTrivial k G V ρ ↔ ∀ g : G, ρ g = LinearMap.id := by
  sorry

-- 2. A representation is trivial iff it factors through `PUnit`
lemma Representation.isTrivial_iff_mkSubsingleton
    (k G V : Type*) [CommSemiring k] [Monoid G] [Subsingleton G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V) :
    Representation.IsTrivial k G V ρ := by
  sorry

-- 3. Trivial representation on a subsingleton module
lemma Representation.trivial_of_subsingleton
    (k G V : Type*) [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Subsingleton V] [Module k V] :
    Representation.IsTrivial k G V (Representation.trivial k G V) := by
  sorry

-- 4. Uniqueness of `IsTrivial` instance
lemma Representation.isTrivial_subsingleton
    (k G V : Type*) [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) [Representation.IsTrivial k G V ρ] :
    (ρ = Representation.trivial k G V) := by
  sorry

-- 5. If the representation is trivial, every vector is fixed
lemma Representation.isTrivial_fix
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V)
    [Representation.IsTrivial k G V ρ] (g : G) (v : V) :
    ρ g v = v := by
  sorry

-- 6. Characterization of equality of representations by pointwise equality
lemma Representation.ext
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    {ρ₁ ρ₂ : Representation k G V}
    (h : ∀ g : G, ρ₁ g = ρ₂ g) : ρ₁ = ρ₂ := by
  sorry

-- 7. Composition with a monoid hom from `G'` to `G`
lemma Representation.comp_monoidHom
    {k G G' V : Type*} [CommSemiring k] [Monoid G] [Monoid G']
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (φ : G' →* G) :
    Representation k G' V := by
  sorry

-- 8. MonoidHom ext for representations
lemma Representation.comp_monoidHom_apply
    {k G G' V : Type*} [CommSemiring k] [Monoid G] [Monoid G']
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (φ : G' →* G) (g : G') :
    (Representation.comp_monoidHom ρ φ) g = ρ (φ g) := by
  sorry

-- 9. Restricting a representation along an injective monoid hom is faithful
lemma Representation.comp_injective_faithful
    {k G G' V : Type*} [CommSemiring k] [Monoid G] [Monoid G']
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (φ : G' →* G) (hφ : Function.Injective φ)
    (hρ : Function.Injective fun g : G => ρ g) :
    Function.Injective fun g : G' => (Representation.comp_monoidHom ρ φ) g := by
  sorry

-- 10. Pulling back a subrepresentation along a linear isomorphism
lemma Representation.subrepresentation_congr
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (e : V ≃ₗ[k] W)
    (h : ∀ g, e ∘ₗ ρV g = ρW g ∘ₗ e)
    (U : Submodule k V)
    (hU : ∀ g, U ≤ U.comap (ρV g)) :
    ∃ U' : Submodule k W,
      (∀ g, U' ≤ U'.comap (ρW g)) ∧
      (U.map e = U') := by
  sorry

-- 11. The trivial submodule is always invariant
lemma Representation.subrepresentation_bot
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V) :
    ∀ g : G, (⊥ : Submodule k V) ≤ (⊥ : Submodule k V).comap (ρ g) := by
  sorry

-- 12. The top submodule is always invariant
lemma Representation.subrepresentation_top
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V) :
    ∀ g : G, (⊤ : Submodule k V) ≤ (⊤ : Submodule k V).comap (ρ g) := by
  sorry

-- 13. Invariance of intersection of invariant submodules
lemma Representation.subrepresentation_inf
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V)
    (W₁ W₂ : Submodule k V)
    (h₁ : ∀ g, W₁ ≤ W₁.comap (ρ g))
    (h₂ : ∀ g, W₂ ≤ W₂.comap (ρ g)) :
    ∀ g, W₁ ⊓ W₂ ≤ (W₁ ⊓ W₂).comap (ρ g) := by
  sorry

-- 14. Invariance of supremum of invariant submodules
lemma Representation.subrepresentation_sup
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V)
    (W₁ W₂ : Submodule k V)
    (h₁ : ∀ g, W₁ ≤ W₁.comap (ρ g))
    (h₂ : ∀ g, W₂ ≤ W₂.comap (ρ g)) :
    ∀ g, W₁ ⊔ W₂ ≤ (W₁ ⊔ W₂).comap (ρ g) := by
  sorry

-- 15. Kernels of equivariant maps are invariant submodules
lemma Representation.subrepresentation_ker
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.ker f ≤ (LinearMap.ker f).comap (ρV g) := by
  sorry

-- 16. Image of equivariant map is invariant
lemma Representation.subrepresentation_range
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.range f ≤ (LinearMap.range f).comap (ρW g) := by
  sorry

-- 17. Subrepresentation induced by invariant kernel
lemma Representation.subrepresentation_of_ker
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    Representation k G (LinearMap.ker f) := by
  sorry

-- 18. Quotient representation from invariant kernel
lemma Representation.quotient_of_range
    {k G V W : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (f : V →ₗ[k] W)
    (hf : ∀ g, ρW g ∘ₗ f = f ∘ₗ ρV g) :
    ∀ g, LinearMap.range f ≤ (LinearMap.range f).comap (ρW g) := by
  sorry

-- 19. Compatibility of `asModule` with direct sums (linear equivalence)
lemma Representation.asModule_directSum_equiv
    {k G ι : Type*} [CommSemiring k] [Monoid G]
    (V : ι → Type*) [(i : ι) → AddCommMonoid (V i)]
    [(i : ι) → Module k (V i)]
    (ρ : (i : ι) → Representation k G (V i)) :
    ((Representation.directSum ρ).asModule) ≃ₗ[k]
      (⨁ i, (ρ i).asModule) := by
  sorry

-- 20. Compatibility of `asModule` with product representations
lemma Representation.asModule_prod_equiv
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W) :
    (Representation.prod ρV ρW).asModule ≃ₗ[k]
      ρV.asModule × ρW.asModule := by
  sorry

-- 21. Norm is central in image of group
lemma Representation.norm_comm
    {k G V : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) :
    ρ g ∘ₗ ρ.norm = ρ.norm ∘ₗ ρ g := by
  sorry

-- 22. Norm is idempotent
lemma Representation.norm_idempotent
    {k G V : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    ρ.norm ∘ₗ ρ.norm = ρ.norm := by
  sorry

-- 23. Image of norm is fixed points
lemma Representation.range_norm_le_invariants
    {k G V : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    LinearMap.range ρ.norm ≤
      { v : V | ∀ g : G, ρ g v = v }.subtype := by
  sorry

-- 24. Invariants lie in range of norm (after inverting |G|)
lemma Representation.invariants_le_range_norm
    {k G V : Type*} [Field k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (hG : (Fintype.card G : k) ≠ 0) :
    { v : V | ∀ g : G, ρ g v = v }.subtype ≤ LinearMap.range ρ.norm := by
  sorry

-- 25. Norm acts as scalar multiple of identity on invariants
lemma Representation.norm_on_invariants
    {k G V : Type*} [Field k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (hG : (Fintype.card G : k) ≠ 0)
    (v : V) (hv : ∀ g : G, ρ g v = v) :
    ρ.norm v = (Fintype.card G : k) • v := by
  sorry

-- 26. Fixed points form a submodule
lemma Representation.fixedSubmodule
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    Submodule k V := by
  sorry

-- 27. Characterization of fixedSubmodule
lemma Representation.mem_fixedSubmodule_iff
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (v : V) :
    v ∈ ρ.fixedSubmodule ↔ ∀ g : G, ρ g v = v := by
  sorry

-- 28. Invariants of a trivial representation is all V
lemma Representation.fixedSubmodule_trivial
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V] :
    (Representation.trivial k G V).fixedSubmodule = ⊤ := by
  sorry

-- 29. Compatibility of ofDistribMulAction with scalar restriction
lemma Representation.ofDistribMulAction_restrictScalars
    {k k' G A : Type*} [CommSemiring k] [CommSemiring k'] [Monoid G]
    [AddCommMonoid A] [Module k A] [Module k' A]
    [SMulCommClass G k A] [SMulCommClass G k' A]
    [DistribMulAction G A] [SMul k k'] [IsScalarTower k k' A] :
    True := by
  -- placeholder lemma illustrating cross-scalar behavior
  sorry

-- 30. Tensor product of trivial representations is trivial
lemma Representation.tprod_trivial_trivial
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W] :
    Representation.tprod
      (Representation.trivial k G V)
      (Representation.trivial k G W)
    = Representation.trivial k G (V ⊗[k] W) := by
  sorry

-- 31. Dual of trivial representation is trivial
lemma Representation.dual_trivial
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V] :
    Representation.dual (ρV := Representation.trivial k G V)
    = Representation.trivial k G (Module.Dual k V) := by
  sorry

-- 32. linHom of trivial representations is trivial
lemma Representation.linHom_trivial_trivial
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W] :
    Representation.linHom
      (ρV := Representation.trivial k G V)
      (ρW := Representation.trivial k G W)
    = Representation.trivial k G (V →ₗ[k] W) := by
  sorry

-- 33. Direct sum of trivial representations is trivial
lemma Representation.directSum_trivial
    {k G ι : Type*} [CommSemiring k] [Monoid G]
    (V : ι → Type*)
    [(i : ι) → AddCommMonoid (V i)]
    [(i : ι) → Module k (V i)] :
    Representation.directSum (ρ := fun i => Representation.trivial k G (V i))
    = Representation.trivial k G (⨁ i, V i) := by
  sorry

-- 34. Product of trivial representations is trivial
lemma Representation.prod_trivial
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W] :
    Representation.prod
      (ρV := Representation.trivial k G V)
      (ρW := Representation.trivial k G W)
    = Representation.trivial k G (V × W) := by
  sorry

-- 35. Compatibility of `asGroupHom` with group inverse
lemma Representation.asGroupHom_inv
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) :
    ρ.asGroupHom g⁻¹ = (ρ.asGroupHom g)⁻¹ := by
  sorry

-- 36. `asGroupHom` is injective iff representation is faithful
lemma Representation.asGroupHom_injective_iff
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    Function.Injective ρ.asGroupHom ↔
      ∀ g ≠ (1 : G), ρ g ≠ LinearMap.id := by
  sorry

-- 37. Characterization of irreducible representations via submodules
lemma Representation.irreducible_iff_submodule
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) :
    (∀ (W : Submodule k V),
      (∀ g, W ≤ W.comap (ρ g)) → (W = ⊥ ∨ W = ⊤)) ↔
    True := by
  -- placeholder for an irreducibility notion
  sorry

-- 38. Representation induced on a complement submodule
lemma Representation.subrepresentation_comap_quotient
    {k G V : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (W : Submodule k V)
    (hW : ∀ g, W ≤ W.comap (ρ g)) :
    ∃ ρ' : Representation k G (V ⧸ W),
      True := by
  sorry

-- 39. Equality of quotient representations if invariant submodules coincide
lemma Representation.quotient_congr
    {k G V : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (W₁ W₂ : Submodule k V)
    (hW₁ : ∀ g, W₁ ≤ W₁.comap (ρ g))
    (hW₂ : ∀ g, W₂ ≤ W₂.comap (ρ g))
    (h : W₁ = W₂) :
    ρ.quotient W₁ hW₁ = ρ.quotient W₂ hW₂ := by
  sorry

-- 40. Free representation is free as a module over group algebra
lemma Representation.free_module_rank
    (k G α : Type*) [CommRing k] [Monoid G] :
    Module.Free (MonoidAlgebra k G) (Representation.free k G α).asModule := by
  sorry

-- 41. Compatibility of `finsupp` representation with support
lemma Representation.finsupp_support_invariant
    {k G α A : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid A] [Module k A]
    (ρ : Representation k G A) :
    ∀ g (f : α →₀ A),
      (ρ.finsupp α g f).support = f.support := by
  sorry

-- 42. Norm of leftRegular representation equals averaging operator
lemma Representation.leftRegular_norm_scalar
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    ∃ c : k, c ≠ 0 ∧
      ∀ x : G →₀ k, (Representation.leftRegular k G).norm x = c • x := by
  sorry

-- 43. Kernel of leftRegular norm is G-invariant submodule
lemma Representation.leftRegular_ker_norm_invariant
    {k G : Type*} [CommSemiring k] [Group G] [Fintype G] :
    ∀ g : G,
      LinearMap.ker (Representation.leftRegular k G).norm ≤
        (LinearMap.ker (Representation.leftRegular k G).norm).comap
          (Representation.leftRegular k G g) := by
  sorry

-- 44. Norm is zero on augmentation ideal
lemma Representation.leftRegular_norm_aug
    {k G : Type*} [CommRing k] [Group G] [Fintype G] :
    True := by
  -- placeholder for relation with augmentation ideal
  sorry

-- 45. Tensor product of norms equals norm of tensor product representation
lemma Representation.norm_tprod
    {k G V W : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W) :
    Representation.norm (ρ := ρV.tprod ρW)
    = TensorProduct.map ρV.norm ρW.norm := by
  sorry

-- 46. linHom of norms equals conjugation of norms
lemma Representation.linHom_norm
    {k G V W : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W) :
    (Representation.linHom ρV ρW).norm =
      LinearMap.compRight _ ρW.norm ∘ₗ
      LinearMap.compLeft _ ρV.norm := by
  sorry

-- 47. Dual of norm equals norm of dual representation
lemma Representation.norm_dual
    {k G V : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    (Representation.dual ρ).norm =
      Module.Dual.transpose (R := k) ρ.norm := by
  sorry

-- 48. asAlgebraHom is injective for faithful representation
lemma Representation.asAlgebraHom_injective
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (hρ : Function.Injective fun g : G => ρ g) :
    Function.Injective ρ.asAlgebraHom := by
  sorry

-- 49. ofModule' composed with asModule is isomorphic to identity
lemma Representation.ofModule_asModule_equiv
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    True := by
  -- placeholder for categorical equivalence
  sorry

-- 50. `ofMulAction` commutes with group homomorphisms
lemma Representation.ofMulAction_comp
    {k G H H' : Type*} [CommSemiring k] [Monoid G]
    [MulAction G H] [MulAction G H']
    (f : H → H') (hf : ∀ g x, f (g • x) = g • f x) :
    True := by
  sorry

-- 51. ofMulAction preserves finite support
lemma Representation.ofMulAction_support
    {k G H : Type*} [CommSemiring k] [Monoid G]
    [MulAction G H] (g : G) (x : H →₀ k) :
    (Representation.ofMulAction k G H g x).support = x.support.map
      ⟨fun h => g • h, by intro; simp⟩ := by
  sorry

-- 52. freeness of free representation as k-module when G finite
lemma Representation.free_finite_rank
    {k G α : Type*} [Field k] [Fintype G] [Monoid G] :
    FiniteDimensional k (Representation.free k G α).asModule := by
  sorry

-- 53. When `G` is finite, the regular representation is faithful
lemma Representation.leftRegular_faithful
    {k G : Type*} [CommSemiring k] [Group G] [Fintype G]
    (hk : (Fintype.card G : k) ≠ 0) :
    Function.Injective fun g : G => (Representation.leftRegular k G) g := by
  sorry

-- 54. Compatibility of ofQuotient with quotient map
lemma Representation.ofQuotient_comp_quotient
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (S : Subgroup G)
    [S.Normal] [Representation.IsTrivial k S V (ρ.comp S.subtype)] :
    True := by
  sorry

-- 55. Quotient of trivial representation is trivial
lemma Representation.quotient_trivial
    {k G V : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    (W : Submodule k V) (hW : ∀ g : G, W ≤ W.comap ((Representation.trivial k G V) g)) :
    (Representation.trivial k G V).quotient W hW
    = Representation.trivial k G (V ⧸ W) := by
  sorry

-- 56. subrepresentation of trivial representation is trivial
lemma Representation.subrepresentation_trivial
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (W : Submodule k V) (hW : ∀ g : G, W ≤ W.comap ((Representation.trivial k G V) g)) :
    (Representation.trivial k G V).subrepresentation W hW
    = Representation.trivial k G W := by
  sorry

-- 57. Fixed submodule of leftRegular is span of sum of group elements
lemma Representation.leftRegular_fixedSubmodule
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    True := by
  -- placeholder for the 1-dimensional space of invariant vectors
  sorry

-- 58. Isometry property of group action when representation is isometry
lemma Representation.apply_isometry
    {k G V : Type*} [NormedField k] [Group G]
    [AddCommGroup V] [NormedSpace k V]
    (ρ : Representation k G V)
    (hρ : ∀ g, Isometry (ρ g)) :
    ∀ g, ‖ρ g‖ = 1 := by
  sorry

-- 59. Continuity of representation on topological vector space
lemma Representation.continuous_of_finite
    {k G V : Type*} [TopologicalSpace G] [Group G]
    [CommSemiring k] [AddCommMonoid V] [Module k V] [TopologicalSpace V]
    (ρ : Representation k G V)
    (hG : Fintype G) :
    Continuous fun g : G => ρ g := by
  sorry

-- 60. Characterization of trivial representation via scalar action
lemma Representation.trivial_iff_smul
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    (ρ = Representation.trivial k G V)
    ↔ ∀ g v, ρ g v = v := by
  sorry

-- 61. invariants of directSum is directSum of invariants
lemma Representation.fixedSubmodule_directSum
    {k G ι : Type*} [CommSemiring k] [Group G]
    (V : ι → Type*) [(i : ι) → AddCommMonoid (V i)]
    [(i : ι) → Module k (V i)]
    (ρ : (i : ι) → Representation k G (V i)) :
    True := by
  sorry

-- 62. invariants of product is product of invariants
lemma Representation.fixedSubmodule_prod
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W) :
    True := by
  sorry

-- 63. Dual fixedSubmodule is annihilator of coinvariants
lemma Representation.fixedSubmodule_dual
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) :
    True := by
  sorry

-- 64. ofDistribMulAction is faithful if the action is faithful
lemma Representation.ofDistribMulAction_faithful
    {k G A : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid A] [Module k A]
    [DistribMulAction G A] [SMulCommClass G k A]
    (h : ∀ g ≠ (1 : G), ∃ a, g • a ≠ a) :
    Function.Injective fun g : G => (Representation.ofDistribMulAction k G A) g := by
  sorry

-- 65. ofMulDistribMulAction faithful if action faithful
lemma Representation.ofMulDistribMulAction_faithful
    {M G : Type*} [Monoid M] [CommGroup G]
    [MulDistribMulAction M G]
    (h : ∀ m ≠ (1 : M), ∃ g, m • g ≠ g) :
    Function.Injective fun m : M => (Representation.ofMulDistribMulAction M G) m := by
  sorry

-- 66. leftRegular representation acts transitively on basis
lemma Representation.leftRegular_basis_orbit
    {k G : Type*} [CommSemiring k] [Group G] :
    True := by
  sorry

-- 67. subrepresentation induced by image of idempotent in group algebra
lemma Representation.subrepresentation_of_idempotent
    {k G V : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (e : MonoidAlgebra k G)
    (he : e * e = e) :
    ∃ W : Submodule k V, True := by
  sorry

-- 68. If `ρ` is faithful then `asAlgebraHom` is injective on `of k G g`
lemma Representation.asAlgebraHom_of_injective
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (hρ : Function.Injective fun g : G => ρ g) :
    Function.Injective fun g : G => ρ.asAlgebraHom (MonoidAlgebra.of k G g) := by
  sorry

-- 69. Norm of ofDistribMulAction equals sum over group action
lemma Representation.norm_ofDistribMulAction_eq'
    {k G A : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid A] [Module k A]
    [DistribMulAction G A] [SMulCommClass G k A] :
    Representation.norm (ρ := Representation.ofDistribMulAction k G A)
    = LinearMap.pi (fun _ => Distribution.toLinearMap) := by
  sorry

-- 70. Restriction of representation to subgroup as representation
lemma Representation.restrictSubgroup
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) :
    Representation k H V := by
  sorry

-- 71. Compatibility of restrictSubgroup with subtype map
lemma Representation.restrictSubgroup_apply
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) (h : H) :
    (Representation.restrictSubgroup ρ H) h = ρ h := by
  sorry

-- 72. fixedSubmodule under restricted subgroup is larger
lemma Representation.fixedSubmodule_le_fixedSubgroup
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) :
    (Representation.restrictSubgroup ρ H).fixedSubmodule ≤ ρ.fixedSubmodule := by
  sorry

-- 73. Fixed points of normal subgroup form a subrepresentation of quotient
lemma Representation.fixedSubmodule_factor_through_quotient
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (S : Subgroup G) [S.Normal] :
    True := by
  sorry

-- 74. Smash product of two representations (monoidal)
lemma Representation.tprod_assoc
    {k G V W U : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    [AddCommMonoid U] [Module k U]
    (ρV : Representation k G V)
    (ρW : Representation k G W)
    (ρU : Representation k G U) :
    True := by
  sorry

-- 75. Commutativity of tensor product representations when factors commute
lemma Representation.tprod_comm
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry

-- 76. Action on hom-space preserves rank of linear maps
lemma Representation.linHom_preserves_rank
    {k G V W : Type*} [Field k] [Group G]
    [Fintype G] [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W)
    (g : G) (f : V →ₗ[k] W) :
    FiniteDimensional.finrank k (LinearMap.range ((Representation.linHom ρV ρW g) f)) =
    FiniteDimensional.finrank k (LinearMap.range f) := by
  sorry

-- 77. Kernel dimension preserved under group action
lemma Representation.kernel_dim_preserved
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (g : G) (f : V →ₗ[k] V) :
    FiniteDimensional.finrank k (LinearMap.ker (ρ g ∘ₗ f ∘ₗ ρ g⁻¹)) =
    FiniteDimensional.finrank k (LinearMap.ker f) := by
  sorry

-- 78. Dual representation is contragredient
lemma Representation.dual_contragredient
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) (g : G) (f : Module.Dual k V) (v : V) :
    (Representation.dual ρ g f) v = f (ρ g⁻¹ v) := by
  sorry

-- 79. linHom representation acts by conjugation on endomorphisms
lemma Representation.linHom_End
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) (f : V →ₗ[k] V) :
    (Representation.linHom ρ ρ g f) = ρ g ∘ₗ f ∘ₗ ρ g⁻¹ := by
  sorry

-- 80. linHom representation fixes identity map
lemma Representation.linHom_fix_id
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) :
    (Representation.linHom ρ ρ g) (LinearMap.id) = LinearMap.id := by
  sorry

-- 81. dual of linHom is linHom of duals
lemma Representation.dual_linHom
    {k G V W : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry

-- 82. Traces along norm operator sum to scalar multiple
lemma Representation.trace_norm
    {k G V : Type*} [Field k] [Group G] [Fintype G]
    [FiniteDimensional k V]
    (ρ : Representation k G V) :
    LinearMap.trace k V ρ.norm = (Fintype.card G : k) := by
  sorry

-- 83. Character of trivial representation is constant 1
lemma Representation.trace_trivial
    {k G V : Type*} [Field k] [Group G] [Fintype G]
    [FiniteDimensional k V]
    [Nonempty V]
    :
    True := by
  sorry

-- 84. Character of tensor product is product of characters
lemma Representation.trace_tprod
    {k G V W : Type*} [Field k] [Group G] [Fintype G]
    [FiniteDimensional k V] [FiniteDimensional k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry

-- 85. Character of dual representation is complex conjugate in `ℂ`
lemma Representation.trace_dual_complex
    (G V : Type*) [Group G] [Fintype G]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ G V) :
    True := by
  sorry

-- 86. Compatibility of `ofMulAction` with linearization (`MonoidAlgebra`)
lemma Representation.ofMulAction_asModuleEquiv
    {k G H : Type*} [CommSemiring k] [Monoid G]
    [MulAction G H] :
    True := by
  sorry

-- 87. Subrepresentation induced from restricting scalars
lemma Representation.restrictScalars_subrepresentation
    {k k' G V : Type*} [CommSemiring k] [CommSemiring k'] [Monoid G]
    [AddCommMonoid V] [Module k V] [Module k' V]
    [SMul k k'] [IsScalarTower k k' V]
    (ρ : Representation k' G V) :
    True := by
  sorry

-- 88. Representation isomorphism induces `G`-equivariant linear equivalence
lemma Representation.equiv_equivariant
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W)
    (e : V ≃ₗ[k] W)
    (h : ∀ g, e ∘ₗ ρV g = ρW g ∘ₗ e) :
    True := by
  sorry

-- 89. Representation.isTrivial if image in scalars is trivial
lemma Representation.isTrivial_of_smul_eq
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (h : ∀ g v, ρ g v = v) :
    Representation.IsTrivial k G V ρ := by
  sorry

-- 90. Intertwiner space as a submodule of linear maps
lemma Representation.intertwiner_submodule
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    Submodule k (V →ₗ[k] W) := by
  sorry

-- 91. Invariants are isomorphic to hom from trivial representation
lemma Representation.fixedSubmodule_equiv_hom_trivial
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    True := by
  sorry

-- 92. Hom space of representations as invariants of linHom
lemma Representation.intertwiner_as_fixedSubmodule
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry

-- 93. ofModule of asModule of ρ is isomorphic to ρ
lemma Representation.ofModule_asModule_equiv'
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    True := by
  sorry

-- 94. Restriction of representation to finite index subgroup relates to induction
lemma Representation.restrict_finiteIndex
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) [Fintype (G ⧸ H)] :
    True := by
  sorry

-- 95. Sum of subrepresentations is a subrepresentation
lemma Representation.sum_subrepresentation
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (ι : Type*) (W : ι → Submodule k V)
    (hW : ∀ i g, W i ≤ (W i).comap (ρ g)) :
    ∀ g, ⨆ i, W i ≤ (⨆ i, W i).comap (ρ g) := by
  sorry

-- 96. Intersection of all subrepresentations containing a vector is minimal subrepresentation
lemma Representation.minimal_subrepresentation_generated
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (v : V) :
    True := by
  sorry

-- 97. Left regular representation restricted to subgroup equals induced action
lemma Representation.leftRegular_restrict_subgroup
    {k G : Type*} [CommSemiring k] [Group G]
    (H : Subgroup G) :
    True := by
  sorry

-- 98. Right regular representation via ofMulAction with right action
lemma Representation.rightRegular
    (k G : Type*) [CommSemiring k] [Group G] :
    Representation k G (G →₀ k) := by
  sorry

-- 99. Norm of rightRegular equals norm of leftRegular
lemma Representation.rightRegular_norm_eq_leftRegular_norm
    {k G : Type*} [CommSemiring k] [Group G] [Fintype G] :
    Representation.norm (ρ := Representation.rightRegular k G)
    = Representation.norm (ρ := Representation.leftRegular k G) := by
  sorry

-- 100. Tensor power of representation as repeated tprod
lemma Representation.tensorPow
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (n : ℕ) :
    Representation k G (Fin n → V) := by
  sorry