import Mathlib

-- 1. Behaviour of `indToCoindAux` with respect to group inversion in the index.
lemma indToCoindAux_inv_index
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (a : A) :
    Rep.indToCoindAux A g a g₁⁻¹ =
      Rep.indToCoindAux A (g⁻¹) (A.ρ ⟨g, by simp⟩ a) g₁ := by
  sorry

-- 2. Behaviour of `indToCoindAux` under conjugation of the index and argument.
lemma indToCoindAux_conj
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (h g g₁ : G) (a : A) :
    Rep.indToCoindAux A (h * g * h⁻¹) a (h * g₁ * h⁻¹) =
      Rep.indToCoindAux A g a g₁ := by
  sorry

-- 3. Support of `indToCoindAux` equals the right coset of `S` containing `g`.
lemma support_indToCoindAux_eq_orbit
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g : G) (a : A) (ha : a ≠ 0) :
    (Rep.indToCoindAux A g a).support =
      MulAction.orbit S g := by
  sorry

-- 4. `indToCoindAux` is zero if the vector is zero.
lemma indToCoindAux_apply_eq_zero_iff
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (a : A) :
    Rep.indToCoindAux A g a g₁ = 0 ↔
      (¬(QuotientGroup.rightRel S).r g₁ g ∨ a = 0) := by
  sorry

-- 5. Injectivity of `indToCoindAux` as a map into functions on a right coset.
lemma indToCoindAux_restrict_injective
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g : G) :
    Function.Injective fun a : A =>
      fun s : S => Rep.indToCoindAux A g a (s * g) := by
  sorry

-- 6. Compatibility of `indToCoindAux` with direct sums of representations.
lemma indToCoindAux_directSum
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) (g g₁ : G) (a : A) (b : B) :
    Rep.indToCoindAux (A ⊞ B) g (a, b) g₁ =
      (Rep.indToCoindAux A g a g₁,
       Rep.indToCoindAux B g b g₁) := by
  sorry

-- 7. Compatibility of `indToCoindAux` with tensor products of representations.
lemma indToCoindAux_tensor
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) (g g₁ : G) (a : A) (b : B) :
    Rep.indToCoindAux (A ⊗ᵣ B) g (a ⊗ₜ b) g₁ =
      Rep.indToCoindAux A g a g₁ ⊗ₜ Rep.indToCoindAux B g b g₁ := by
  sorry

-- 8. `indToCoindAux` commutes with duals of representations (pointwise dual).
lemma indToCoindAux_dual
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (φ : Module.Dual k A) :
    Rep.indToCoindAux Aᵐᵒᵖ g φ g₁ =
      fun a => φ (Rep.indToCoindAux A g a g₁) := by
  sorry

-- 9. Naturality of `indToCoind` with respect to morphisms of representations.
lemma indToCoind_naturality
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    {A B : Rep k S} (f : A ⟶ B) :
    Rep.indToCoind B ∘ₗ (Rep.ind S.subtype).map f =
      (Rep.coind S.subtype).map f ∘ₗ Rep.indToCoind A := by
  sorry

-- 10. `indToCoind` is compatible with direct sums.
lemma indToCoind_directSum
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) :
    Rep.indToCoind (A ⊞ B) =
      ((Rep.indToCoind A).coprod (Rep.indToCoind B)) := by
  sorry

-- 11. `indToCoind` is compatible with tensor product of representations.
lemma indToCoind_tensor
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) :
    Rep.indToCoind (A ⊗ᵣ B) =
      (Rep.indToCoind A).tensor (Rep.indToCoind B) := by
  sorry

-- 12. `indToCoind` is compatible with trivial representation.
lemma indToCoind_trivial
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] :
    Rep.indToCoind (Rep.trivial k S) =
      (LinearMap.comp _ _) := by
  sorry

-- 13. `coindToInd` is natural with respect to representation morphisms.
lemma coindToInd_naturality
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    {A B : Rep k S} (f : A ⟶ B) :
    Rep.coindToInd B ∘ₗ (Rep.coind S.subtype).map f =
      (Rep.ind S.subtype).map f ∘ₗ Rep.coindToInd A := by
  sorry

-- 14. `coindToInd` applied to a function supported in a single right coset.
lemma coindToInd_of_support_single_coset
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) (g : G) (f : Rep.coind S.subtype A)
    (h : f.1.support ⊆ {x | (QuotientGroup.rightRel S).r x g}) :
    Rep.coindToInd A f =
      Rep.IndV.mk S.subtype _ g (f.1 g) := by
  sorry

-- 15. `coindToInd` is injective for faithful representations when the index is finite.
lemma coindToInd_injective_of_faithful
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [FaithfulSMul S A] :
    Function.Injective (Rep.coindToInd A) := by
  sorry

-- 16. `coindToInd` is surjective if the representation is induced from the trivial one.
lemma coindToInd_surjective_for_induced_trivial
    {k G : Type*} [CommRing k] [Group G] (S : Subgroup G) [S.FiniteIndex] :
    Function.Surjective
      (Rep.coindToInd (Rep.trivial k S)) := by
  sorry

-- 17. `indCoindIso` respects direct sums.
lemma indCoindIso_directSum
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    [S.FiniteIndex]
    (A B : Rep k S) :
    Rep.indCoindIso (A ⊞ B) =
      (Rep.indCoindIso A).coprod (Rep.indCoindIso B) := by
  sorry

-- 18. `indCoindIso` respects tensor products.
lemma indCoindIso_tensor
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    [S.FiniteIndex]
    (A B : Rep k S) :
    Rep.indCoindIso (A ⊗ᵣ B) =
      (Rep.indCoindIso A).tensorIso (Rep.indCoindIso B) := by
  sorry

-- 19. `indCoindIso` is compatible with duals of finite-dimensional representations.
lemma indCoindIso_dual
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) [FiniteDimensional k A] :
    (Rep.indCoindIso Aᵐᵒᵖ).symm =
      ((Rep.indCoindIso A).dual) := by
  sorry

-- 20. `indCoindIso` is trivial for index-one subgroups.
lemma indCoindIso_subsingleton_index
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    [Subsingleton (QuotientGroup.quotient S)] [S.FiniteIndex]
    (A : Rep k S) :
    Rep.indCoindIso A =
      Iso.refl _ := by
  sorry

-- 21. Naturality of `indCoindIso` under subgroup inclusion maps.
lemma indCoindIso_naturality_subgroup_inclusion
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (hST : S ≤ T) [DecidableRel (QuotientGroup.rightRel S)]
    [DecidableRel (QuotientGroup.rightRel T)] [S.FiniteIndex] [T.FiniteIndex]
    (A : Rep k S) :
    ((Rep.indFunctor k S.subtype).map
        ((Action.restrictHom k hST).obj A)) ≫
      (Rep.indCoindIso ((Action.restrictHom k hST).obj A)).hom =
    (Rep.indCoindIso A).hom ≫
      ((Rep.coindFunctor k S.subtype).map
        ((Action.restrictHom k hST).obj A)) := by
  sorry

-- 22. Compatibility of `indCoindNatIso` with composition of subgroup inclusions.
lemma indCoindNatIso_comp_subtype
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} :
    Rep.indCoindNatIso k (S ⊓ T) =
      (Rep.indCoindNatIso k S).whiskerRight _ ≪≫
      (Rep.indCoindNatIso k T) := by
  sorry

-- 23. Induction-coinduction natural iso respects isomorphisms of subgroups.
lemma indCoindNatIso_congr_subgroup
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (e : S ≃* T)
    [DecidableRel (QuotientGroup.rightRel S)]
    [DecidableRel (QuotientGroup.rightRel T)]
    [S.FiniteIndex] [T.FiniteIndex] :
    (Rep.indCoindNatIso k S).app ((Action.equivSubgroup k e).functor.obj _) =
      (Rep.indCoindNatIso k T).app _ := by
  sorry

-- 24. Dimension equality of induced and coinduced representations over a field.
lemma finiteDimensional_ind_eq_coind
    {k G : Type*} [Field k] [Group G] {S : Subgroup G} [Fintype G] [Fintype S]
    (A : Rep k S) [FiniteDimensional k A] :
    FiniteDimensional.finrank k ((Rep.ind S.subtype A)) =
      FiniteDimensional.finrank k ((Rep.coind S.subtype A)) := by
  sorry

-- 25. Frobenius reciprocity via `resIndAdjunction` as equality of hom-sets.
lemma hom_equiv_res_ind_cardinality
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    [Fintype G] [Fintype S] [S.FiniteIndex]
    (A : Rep k S) (B : Rep k G) :
    Fintype.card (A ⟶ (Rep.Action.res _ S.subtype).obj B) =
      Fintype.card ((Rep.indFunctor k S.subtype).obj A ⟶ B) := by
  sorry

-- 26. Frobenius reciprocity via `coindResAdjunction` as equality of hom-sets.
lemma hom_equiv_coind_res_cardinality
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    [Fintype G] [Fintype S] [S.FiniteIndex]
    (A : Rep k S) (B : Rep k G) :
    Fintype.card ((Rep.coindFunctor k S.subtype).obj A ⟶ B) =
      Fintype.card (A ⟶ (Rep.Action.res _ S.subtype).obj B) := by
  sorry

-- 27. `resIndAdjunction` counit is an isomorphism for index-one subgroups.
lemma resIndAdjunction_counit_isIso_of_index_one
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (h : index S = 1) :
    ∀ A : Rep k S, IsIso ((Rep.resIndAdjunction k S).counit.app A) := by
  sorry

-- 28. `coindResAdjunction` unit is an isomorphism for index-one subgroups.
lemma coindResAdjunction_unit_isIso_of_index_one
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (h : index S = 1) :
    ∀ A : Rep k S, IsIso ((Rep.coindResAdjunction k S).unit.app A) := by
  sorry

-- 29. Character of induced representation equals corestriction of character for finite groups.
lemma char_ind_eq_coind_char
    {k G : Type*} [Field k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (A : Rep k S) :
    Rep.character k ((Rep.indFunctor k S.subtype).obj A) =
      Rep.character k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry

-- 30. `indCoindIso` respects characters.
lemma char_indCoindIso
    {k G : Type*} [Field k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (A : Rep k S) :
    Rep.character k ((Rep.indFunctor k S.subtype).obj A) =
      Rep.character k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry

-- 31. Restriction of an induced representation decomposes into coset-translates.
lemma res_ind_decompose
    {k G : Type*} [CommRing k] [Group G] {S T : Subgroup G}
    [Fintype (Quotient (QuotientGroup.rightRel S))] (A : Rep k S) :
    (Rep.Action.res _ T.subtype).obj ((Rep.indFunctor k S.subtype).obj A) ≅
      ⨁ g : Quotient (QuotientGroup.rightRel S),
        (Action.conjRestrict k g.out⁻¹).obj
          ((Rep.Action.res _ (S.subtype)).obj A) := by
  sorry

-- 32. Induction from `S` to `G` followed by restriction to `S` contains `A` as summand.
lemma ind_res_contains_subrepresentation
    {k G : Type*} [Field k] [Group G] {S : Subgroup G} [Fintype (Quotient (QuotientGroup.rightRel S))]
    (A : Rep k S) :
    Nonempty (A ⟶
      (Rep.Action.res _ S.subtype).obj ((Rep.indFunctor k S.subtype).obj A)) := by
  sorry

-- 33. Behaviour of `coindToInd` under group homomorphisms on the group argument.
lemma coindToInd_map_group_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (φ : G →* H) {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.coindToInd A) =
      (LinearMap.comp _ _) := by
  sorry

-- 34. Behaviour of `indToCoind` with respect to inflation from quotient group.
lemma indToCoind_inflation
    {k G : Type*} [CommRing k] [Group G]
    {S N : Subgroup G} (hN : N ⊆ S) [Normal N]
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k (S.comap (QuotientGroup.mk' N))) :
    Rep.indToCoind A =
      (Rep.indToCoind ((Action.inflation k hN).obj A)) := by
  sorry

-- 35. `coindToInd` preserves finite generation of modules.
lemma coindToInd_preserves_fg
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [Module.Finite k A] :
    Module.Finite k ((Rep.ind S.subtype A)) := by
  sorry

-- 36. `indToCoind` preserves finite presentation.
lemma indToCoind_preserves_finite_presentation
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) [Module.FinitePresentation k A] :
    Module.FinitePresentation k ((Rep.coind S.subtype A)) := by
  sorry

-- 37. Induced representation of zero representation is zero.
lemma ind_zero_rep
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    (h : (⊥ : Rep k S)) :
    (Rep.indFunctor k S.subtype).obj h ≅ ⊥ := by
  sorry

-- 38. Coinduced representation of zero representation is zero.
lemma coind_zero_rep
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    (h : (⊥ : Rep k S)) :
    (Rep.coindFunctor k S.subtype).obj h ≅ ⊥ := by
  sorry

-- 39. Induction of a simple representation is semisimple over an algebraically closed field.
lemma ind_simple_semisimple
    {k G : Type*} [Field k] [IsAlgClosed k] [Group G]
    {S : Subgroup G} [Fintype G] [Fintype S]
    (A : Rep k S) [Simple A] :
    IsSemisimple k ((Rep.indFunctor k S.subtype).obj A) := by
  sorry

-- 40. Coinduction of a simple representation is semisimple over an algebraically closed field.
lemma coind_simple_semisimple
    {k G : Type*} [Field k] [IsAlgClosed k] [Group G]
    {S : Subgroup G} [Fintype G] [Fintype S]
    (A : Rep k S) [Simple A] :
    IsSemisimple k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry

-- 41. Under finite index, coinduction is exact.
lemma coindFunctor_exact
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.coindFunctor k S.subtype).IsExact := by
  sorry

-- 42. Under finite index, induction is exact.
lemma indFunctor_exact
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.indFunctor k S.subtype).IsExact := by
  sorry

-- 43. Equality of trace of an element acting on induced and coinduced representations.
lemma trace_ind_eq_coind
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [Fintype G] [Fintype S] [S.FiniteIndex]
    (A : Rep k S) (g : G) :
    LinearMap.trace k _ ((Rep.indFunctor k S.subtype).obj A).ρ ⟨g, by simp⟩ =
      LinearMap.trace k _ ((Rep.coindFunctor k S.subtype).obj A).ρ ⟨g, by simp⟩ := by
  sorry

-- 44. `indCoindIso` intertwines G-actions.
lemma indCoindIso_commutes_with_action
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) (g : G) :
    ((Rep.indCoindIso A).hom.hom) ∘
      ((Rep.ind S.subtype A).ρ ⟨g, by simp⟩) =
    ((Rep.coind S.subtype A).ρ ⟨g, by simp⟩) ∘
      ((Rep.indCoindIso A).hom.hom) := by
  sorry

-- 45. `indCoindIso` commutes with restriction to a further subgroup.
lemma indCoindIso_res_comm
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    [DecidableRel (QuotientGroup.rightRel T)] [S.FiniteIndex] [T.FiniteIndex]
    (hTS : T ≤ S) (A : Rep k S) :
    ((Action.res k T.subtype).map (Rep.indCoindIso A).hom) =
      (Rep.indCoindIso ((Action.restrictHom k hTS).obj A)).hom := by
  sorry

-- 46. Compatibility of `resIndAdjunction` and `coindResAdjunction`.
lemma resInd_coindRes_compatible
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    ((Rep.resIndAdjunction k S).comp (Rep.coindResAdjunction k S)) =
      Adjunction.id (Action.res k S.subtype) := by
  sorry

-- 47. Coherence of `indCoindIso` with composition of adjunctions.
lemma indCoindIso_adjunction_coherence
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    ((Rep.indCoindNatIso k S).hom.app _) ≫
      ((Rep.resCoindAdjunction k S.subtype).counit.app _) =
    ((Rep.resIndAdjunction k S).counit.app _) := by
  sorry

-- 48. `indCoindIso` yields isomorphism of endomorphism rings.
lemma indCoindIso_endRingEquiv
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    End ((Rep.ind S.subtype A)) ≃+* End ((Rep.coind S.subtype A)) := by
  sorry

-- 49. Behaviour of `indCoindIso` for trivial group.
lemma indCoindIso_trivial_group
    {k : Type*} [CommRing k]
    (G : Subgroup (⊤ : Subgroup (Unit))) (A : Rep k G) [DecidableRel (QuotientGroup.rightRel G)]
    [G.FiniteIndex] :
    Rep.indCoindIso A =
      Iso.refl _ := by
  sorry

-- 50. Compatibility of `indToCoind` with scalar extension.
lemma indToCoind_smul_baseChange
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) :
    Algebra.linearMap k k' ∘ₗ (Rep.indToCoind A) =
      (Rep.indToCoind (Rep.baseChange k' A)) ∘ₗ
        (Algebra.linearMap k k') := by
  sorry

-- 51. Coinduction commutes with base change for finite index subgroups.
lemma coind_baseChange_commute
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.coindFunctor k S.subtype ⋙ Rep.baseChangeFunctor k k' _) ≅
      (Rep.baseChangeFunctor k k' _) ⋙ (Rep.coindFunctor k' S.subtype) := by
  sorry

-- 52. Induction commutes with base change for finite index subgroups.
lemma ind_baseChange_commute
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.indFunctor k S.subtype ⋙ Rep.baseChangeFunctor k k' _) ≅
      (Rep.baseChangeFunctor k k' _) ⋙ (Rep.indFunctor k' S.subtype) := by
  sorry

-- 53. Double induction from S to G then to H is same as single induction.
lemma double_induction_is_induction
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {S : Subgroup G} (φ : G →* H) [S.FiniteIndex] :
    (Rep.indFunctor k (Subgroup.map φ S).subtype) ⋙
      (Rep.indFunctor k S.subtype) ≅
    Rep.indFunctor k (S.subtype.comp φ) := by
  sorry

-- 54. Coinduction is compatible with restriction through inclusion of subgroups.
lemma coind_res_inclusion_comm
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (h : S ≤ T) [S.FiniteIndex] [T.FiniteIndex] :
    (Rep.coindFunctor k S.subtype) ≅
      (Action.restrictHom k h).op ⋙ (Rep.coindFunctor k T.subtype) := by
  sorry

-- 55. Induction respects inclusions of subgroups via transitivity.
lemma ind_transitivity
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (hST : S ≤ T) (hTG : T ≤ ⊤) [S.FiniteIndex] [T.FiniteIndex] :
    Rep.indFunctor k S.subtype ≅
      Rep.indFunctor k T.subtype ⋙
        (Action.restrictHom k hST).functor := by
  sorry

-- 56. Coinduction transitivity.
lemma coind_transitivity
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (hST : S ≤ T) (hTG : T ≤ ⊤) [S.FiniteIndex] [T.FiniteIndex] :
    Rep.coindFunctor k S.subtype ≅
      Rep.coindFunctor k T.subtype ⋙
        (Action.restrictHom k hST).functor := by
  sorry

-- 57. `indCoindIso` is symmetric with respect to swapping group and opposite group.
lemma indCoindIso_op
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indCoindIso (Rep.op A)) =
      ((Rep.indCoindIso A).op) := by
  sorry

-- 58. Behavior of `indCoindIso` under equivalence of group representations.
lemma indCoindIso_congr_rep_equiv
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    {A B : Rep k S} (e : A ≅ B) :
    (Rep.indCoindIso B).hom =
      (Rep.indFunctor k S.subtype).map e.hom ≫
        (Rep.indCoindIso A).hom ≫
        (Rep.coindFunctor k S.subtype).map e.inv := by
  sorry

-- 59. `resIndAdjunction` is compatible with conjugation by an element of G.
lemma resIndAdjunction_conj
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (g : G) :
    (Rep.resIndAdjunction k (S.map (MulAut.conj g).toMonoidHom)) =
      (Rep.resIndAdjunction k S) := by
  sorry

-- 60. `coindResAdjunction` is compatible with conjugation by an element of G.
lemma coindResAdjunction_conj
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (g : G) :
    (Rep.coindResAdjunction k (S.map (MulAut.conj g).toMonoidHom)) =
      (Rep.coindResAdjunction k S) := by
  sorry

-- 61. Induction from a normal subgroup commutes with quotienting by that subgroup.
lemma ind_normal_quotient_comm
    {k G : Type*} [CommRing k] [Group G]
    {N : Subgroup G} [Normal N] [N.FiniteIndex]
    (A : Rep k N) :
    (Rep.indFunctor k N.subtype).obj A ≅
      (Rep.inflationFunctor k N).obj
        ((Rep.indFunctor k (Subgroup.botSubgroup _).subtype).obj A) := by
  sorry

-- 62. Coinduction from a normal subgroup commutes with quotienting by that subgroup.
lemma coind_normal_quotient_comm
    {k G : Type*} [CommRing k] [Group G]
    {N : Subgroup G} [Normal N] [N.FiniteIndex]
    (A : Rep k N) :
    (Rep.coindFunctor k N.subtype).obj A ≅
      (Rep.inflationFunctor k N).obj
        ((Rep.coindFunctor k (Subgroup.botSubgroup _).subtype).obj A) := by
  sorry

-- 63. Compatibility of `indToCoindAux` with restriction of scalars along ring morphisms.
lemma indToCoindAux_restrictScalars
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g : G) :
    (LinearMap.restrictScalars k (Rep.indToCoindAux (Rep.baseChange k' A) g)) =
      Rep.indToCoindAux A g := by
  sorry

-- 64. `coindToInd` is compatible with restriction of scalars.
lemma coindToInd_restrictScalars
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) :
    (LinearMap.restrictScalars k (Rep.coindToInd (Rep.baseChange k' A))) =
      Rep.coindToInd A := by
  sorry

-- 65. Equality of kernels of `indToCoind` and `coindToInd` under finite index.
lemma ker_indToCoind_eq_ker_coindToInd
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indToCoind A).ker =
      (Rep.coindToInd A).ker := by
  sorry

-- 66. Equality of images of `indToCoind` and `coindToInd` under finite index.
lemma range_indToCoind_eq_range_coindToInd
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indToCoind A).range =
      (Rep.coindToInd A).range := by
  sorry

-- 67. `indToCoind` is an isomorphism if and only if `coindToInd` is.
lemma isIso_indToCoind_iff_isIso_coindToInd
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    IsIso (Rep.indToCoind A) ↔ IsIso (Rep.coindToInd A) := by
  sorry

-- 68. `indCoindNatIso` is unique up to unique isomorphism.
lemma indCoindNatIso_unique
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (α β : Rep.indFunctor k S.subtype ≅ Rep.coindFunctor k S.subtype) :
    α = β := by
  sorry

-- 69. Functoriality of `resIndAdjunction_homEquiv` in the second argument.
lemma resIndAdjunction_homEquiv_natural_in_B
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) {B₁ B₂ : Rep k G} (f : B₁ ⟶ B₂) :
    ∀ g,
    (Rep.resIndAdjunction k S).homEquiv _ _ (g ≫
      (Action.res k S.subtype).map f) =
    ((Rep.indFunctor k S.subtype).map f) ≫
      (Rep.resIndAdjunction k S).homEquiv _ _ g := by
  sorry

-- 70. Functoriality of `coindResAdjunction_homEquiv` in the first argument.
lemma coindResAdjunction_homEquiv_natural_in_A
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    {A₁ A₂ : Rep k S} (f : A₁ ⟶ A₂) (B : Rep k G) :
    ∀ g,
    (Rep.coindResAdjunction k S).homEquiv _ _ ((Rep.coindFunctor k S.subtype).map f ≫ g) =
    (Action.res k S.subtype).map f ≫
      (Rep.coindResAdjunction k S).homEquiv _ _ g := by
  sorry

-- 71. Induction preserves irreducible representations in some semi-simple cases.
lemma ind_irreducible_of_index_prime
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} (h : Nat.Prime (Subgroup.index S))
    (A : Rep k S) [Irreducible A] :
    Irreducible ((Rep.indFunctor k S.subtype).obj A) ∨
      IsEmpty ((Rep.indFunctor k S.subtype).obj A) := by
  sorry

-- 72. Coinduction preserves irreducible representations in some semi-simple cases.
lemma coind_irreducible_of_index_prime
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} (h : Nat.Prime (Subgroup.index S))
    (A : Rep k S) [Irreducible A] :
    Irreducible ((Rep.coindFunctor k S.subtype).obj A) ∨
      IsEmpty ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry

-- 73. Induction of a trivial 1-dimensional representation is permutation representation on cosets.
lemma ind_trivial_is_permutation
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [Fintype (Quotient (QuotientGroup.rightRel S))] :
    (Rep.indFunctor k S.subtype).obj (Rep.trivial k S) ≅
      Rep.permRep k G (Quotient (QuotientGroup.rightRel S)) := by
  sorry

-- 74. Coinduction of a trivial 1-dimensional representation is the dual permutation representation.
lemma coind_trivial_is_dual_permutation
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [Fintype (Quotient (QuotientGroup.rightRel S))] :
    (Rep.coindFunctor k S.subtype).obj (Rep.trivial k S) ≅
      (Rep.permRep k G (Quotient (QuotientGroup.rightRel S)))ᵐᵒᵖ := by
  sorry

-- 75. Relation between `indToCoindAux` and convolution on the group.
lemma indToCoindAux_convolution
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g h : G) (a : A) :
    ∑ x : G, Rep.indToCoindAux A g a (x * h) =
      Rep.indToCoindAux A (g * h⁻¹) a 1 := by
  sorry

-- 76. Symmetry of `indToCoindAux` under interchange of `g` and `g₁` modulo subgroup action.
lemma indToCoindAux_symmetry_mod_S
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (a : A)
    (h : ∃ s : S, g₁ = s * g) :
    Rep.indToCoindAux A g a g₁ =
      A.ρ (Classical.some h) (Rep.indToCoindAux A g a g) := by
  sorry

-- 77. Coinduction of a projective module is projective under finite index.
lemma coind_projective
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [Module.Projective k A] :
    Module.Projective k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry

-- 78. Induction of an injective module is injective under finite index.
lemma ind_injectiveModule
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [Module.Injective k A] :
    Module.Injective k ((Rep.indFunctor k S.subtype).obj A) := by
  sorry

-- 79. Equivalence of categories between representations where induction and coinduction are inverse.
lemma ind_coind_equiv_of_group_finite
    {k G : Type*} [Field k] [Group G] [Fintype G]
    (S : Subgroup G) [Fintype S] [S.FiniteIndex] :
    (Rep.indFunctor k S.subtype) ⋙ (Rep.coindFunctor k S.subtype) ≅
      𝟭 _ := by
  sorry

-- 80. `indCoindIso` gives isometry w.r.t. natural inner product on characters for finite groups.
lemma indCoindIso_character_inner_product
    {k G : Type*} [IsROrC k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (A : Rep k S) :
    Complex.inner (Rep.character k ((Rep.indFunctor k S.subtype).obj A))
                  (Rep.character k ((Rep.indFunctor k S.subtype).obj A)) =
    Complex.inner (Rep.character k ((Rep.coindFunctor k S.subtype).obj A))
                  (Rep.character k ((Rep.coindFunctor k S.subtype).obj A)) := by
  sorry

-- 81. `indToCoind` is compatible with taking invariants under S.
lemma indToCoind_invariants
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) :
    ((A ≃ₗ[k] A^S).toLinearMap) ∘ₗ (Rep.indToCoind A) =
      (Rep.indToCoind (A^S)) ∘ₗ ((A ≃ₗ[k] A^S).toLinearMap) := by
  sorry

-- 82. `coindToInd` is compatible with taking coinvariants under S.
lemma coindToInd_coinvariants
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) :
    ((A ⧸ (A.subspaceInvariants S)).subtype) ∘ₗ
      (Rep.coindToInd A) =
      (Rep.coindToInd (A ⧸ (A.subspaceInvariants S))) ∘ₗ
        ((A ⧸ (A.subspaceInvariants S)).subtype) := by
  sorry

-- 83. Induction passes through direct limits of representations.
lemma ind_commutes_with_colimits
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.indFunctor k S.subtype).PreservesColimits := by
  sorry

-- 84. Coinduction preserves limits of representations.
lemma coind_commutes_with_limits
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.coindFunctor k S.subtype).PreservesLimits := by
  sorry

-- 85. `indCoindIso` is compatible with filtered colimits.
lemma indCoindIso_filtered_colimits
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    {J : Type*} [Category J] [IsFiltered J]
    (F : J ⥤ Rep k S) :
    (Rep.indFunctor k S.subtype).obj (colimit F) ≅
      (Rep.coindFunctor k S.subtype).obj (colimit F) := by
  sorry

-- 86. `resIndAdjunction` identifies Hom-sets as modules over the center of k[G].
lemma resIndAdjunction_center_module
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    (A : Rep k S) (B : Rep k G) :
    ((Rep.resIndAdjunction k S).homEquiv A B).toLinearMap =
      ((Rep.resIndAdjunction k S).homEquiv A B).toLinearMap.restrictScalars
        (Algebra.center k) := by
  sorry

-- 87. `coindResAdjunction` identifies Hom-sets as modules over the center of k[G].
lemma coindResAdjunction_center_module
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    (A : Rep k S) (B : Rep k G) :
    ((Rep.coindResAdjunction k S).homEquiv A B).toLinearMap =
      ((Rep.coindResAdjunction k S).homEquiv A B).toLinearMap.restrictScalars
        (Algebra.center k) := by
  sorry

-- 88. Induction and coinduction preserve finiteness of support in permutation representations.
lemma ind_coind_support_finite
    {k G : Type*} [CommRing k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (X : Type*) [Fintype X] (ρ : G ↪ Perm X) :
    Fintype.card X =
      Fintype.card X := by
  sorry

-- 89. `indCoindIso` is compatible with taking opposite modules.
lemma indCoindIso_opposite
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indCoindIso Aᵐᵒᵖ).symm =
      ((Rep.indCoindIso A).op) := by
  sorry

-- 90. Induction and coinduction are isomorphic as functors, not just pointwise.
lemma ind_coind_functor_iso
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    Rep.indFunctor k S.subtype ≅
      Rep.coindFunctor k S.subtype := by
  sorry

-- 91. Existence of a canonical G-linear isomorphism between Ind and Coind modules.
lemma ind_coind_module_iso
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    ∃ φ : (Rep.ind S.subtype A) ≃ₗ[k] (Rep.coind S.subtype A),
      ∀ g : G, φ.toLinearMap ∘
        ((Rep.ind S.subtype A).ρ ⟨g, by simp⟩) =
          ((Rep.coind S.subtype A).ρ ⟨g, by simp⟩) ∘ φ.toLinearMap := by
  sorry

-- 92. Kernel of induction map for trivial representation is zero.
lemma ker_ind_trivial
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.indFunctor k S.subtype).map
      (0 : Rep.trivial k S ⟶ Rep.trivial k S) = 0 := by
  sorry

-- 93. Kernel of coinduction map for trivial representation is zero.
lemma ker_coind_trivial
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.coindFunctor k S.subtype).map
      (0 : Rep.trivial k S ⟶ Rep.trivial k S) = 0 := by
  sorry

-- 94. Induction and coinduction preserve exact sequences of representations.
lemma ind_coind_preserve_exact
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    (A B C : Rep k S) (f : A ⟶ B) (g : B ⟶ C)
    (hExact : Exact f g) :
    Exact ((Rep.indFunctor k S.subtype).map f)
          ((Rep.indFunctor k S.subtype).map g) ∧
    Exact ((Rep.coindFunctor k S.subtype).map f)
          ((Rep.coindFunctor k S.subtype).map g) := by
  sorry

-- 95. Induction is left adjoint to restriction via `indResAdjunction`.
lemma ind_is_left_adjoint_to_res
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    Rep.indFunctor k S.subtype ⊣ Action.res k S.subtype :=
  Rep.indResAdjunction k S.subtype

-- 96. Coinduction is right adjoint to restriction via `resCoindAdjunction`.
lemma coind_is_right_adjoint_to_res
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    Action.res k S.subtype ⊣ Rep.coindFunctor k S.subtype :=
  Rep.resCoindAdjunction k S.subtype

-- 97. `indCoindNatIso` is compatible with composition with any endofunctor on `Rep k S`.
lemma indCoindNatIso_whiskerLeft
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) (F : Rep k S ⥤ Rep k S) :
    (F ⋙ Rep.indFunctor k S.subtype) ≅
      (F ⋙ Rep.coindFunctor k S.subtype) := by
  sorry

-- 98. `indCoindNatIso` is compatible with composition with any endofunctor on `Rep k G`.
lemma indCoindNatIso_whiskerRight
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) (F : Rep k G ⥤ Rep k G) :
    (Rep.indFunctor k S.subtype ⋙ F) ≅
      (Rep.coindFunctor k S.subtype ⋙ F) := by
  sorry

-- 99. The composite of `indCoindNatIso` with itself is the identity natural isomorphism.
lemma indCoindNatIso_involutive
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    Rep.indCoindNatIso k S ≪≫ (Rep.indCoindNatIso k S).symm =
      Iso.refl _ := by
  sorry

-- 100. The composite in the other order is the identity.
lemma indCoindNatIso_involutive'
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    (Rep.indCoindNatIso k S).symm ≪≫ Rep.indCoindNatIso k S =
      Iso.refl _ := by
  sorry