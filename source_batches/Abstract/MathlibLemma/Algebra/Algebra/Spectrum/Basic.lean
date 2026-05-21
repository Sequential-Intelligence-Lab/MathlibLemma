import Mathlib

lemma spectrum.nonempty_of_finiteDimensional
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [FiniteDimensional R A]
    (a : A) :
    (spectrum R a).Nonempty := by
  sorry

lemma spectrum.finite_of_finiteDimensional
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [FiniteDimensional R A]
    (a : A) :
    (spectrum R a).Finite := by
  sorry

lemma spectrum.subset_closure_eval₂_polynomialRoots
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ { r : R | ∃ p : Polynomial R, Polynomial.aeval a p = 0 ∧ p.Eval r = 0 } := by
  sorry

lemma spectrum.eq_empty_iff_isUnit_subsingleton
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = ∅ ↔ (∀ r : R, IsUnit (algebraMap R A r - a)) := by
  sorry

lemma spectrum.monotone_of_alg_hom_injective
    {R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (hf : Function.Injective f)
    (a b : A) (h : a ≤ b) :
    spectrum R (f a) ⊆ spectrum R (f b) := by
  sorry

lemma spectrum.image_subalgebra_coe_subsingleton
    {R A S : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [SetLike S A] [SubsemiringClass S A] [SMulMemClass S R A]
    (s : S) [Subsingleton (spectrum R (0 : A))] :
    (spectrum R (0 : A)) = ∅ := by
  sorry

lemma spectrum.eq_of_eq_pow
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a b : A) (n : ℕ) (hn : 0 < n) (h : a ^ n = b ^ n) :
    spectrum R a = spectrum R b := by
  sorry

lemma spectrum.isClosed_of_isClosed_resolventSet
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A)
    (h : IsOpen (resolventSet R a)) :
    IsClosed (spectrum R a) := by
  sorry

lemma spectrum.subset_of_mul_commute
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    {a b : A} (h : Commute a b) :
    spectrum R (a * b) ⊆ spectrum R (b * a) := by
  sorry

lemma spectrum.smul_subset_smul_of_isClosed
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [TopologicalSpace R]
    (a : A) (c : R) :
    c • spectrum R a ⊆ spectrum R (c • a) := by
  sorry

lemma spectrum.image_algHom_eq_image
    {F R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [Ring B] [Algebra R B] [FunLike F A B] [AlgHomClass F R A B]
    (f : F) (a : A) :
    (fun r => r) ⁻¹' spectrum R ((f : A → B) a) ⊆ spectrum R a := by
  sorry

lemma spectrum.subset_singleton_of_isUnit_sub_eq_zero
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r : R) (h : IsUnit (algebraMap R A r - a)) :
    spectrum R a ⊆ {r} := by
  sorry

lemma spectrum.ssubset_univ_of_nontrivial
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A] [Nontrivial A]
    (a : A) :
    spectrum R a ⊂ (Set.univ : Set R) := by
  sorry

lemma spectrum.subset_of_pow_eq_zero
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (n : ℕ) (hn : 0 < n) (h : a ^ n = 0) :
    spectrum R a ⊆ {0} := by
  sorry

lemma spectrum.eq_singleton_of_isNilpotent
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) (ha : IsNilpotent a) :
    spectrum R a = {0} := by
  sorry

lemma spectrum.subset_real_points_of_isROrC
    {𝕂 A : Type*} [IsROrC 𝕂] [Ring A] [Algebra 𝕂 A]
    (a : A) (h : IsSelfAdjoint a) :
    spectrum 𝕂 a ⊆ {z : 𝕂 | IsROrC.re z = z} := by
  sorry

lemma spectrum.subset_closedBall_norm
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) :
    spectrum 𝕂 a ⊆ {z : 𝕂 | ‖z‖ ≤ ‖a‖} := by
  sorry

lemma spectrum.bound_of_norm_le
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) :
    ∀ z ∈ spectrum 𝕂 a, ‖z‖ ≤ ‖a‖ := by
  sorry

lemma spectrum.mem_of_polynomial_aeval_eq_zero
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    {a : A} {r : R} {p : Polynomial R}
    (hp : Polynomial.aeval a p = 0)
    (hr : p.Eval r = 0)
    (hpmonic : p.Monic) :
    r ∈ spectrum R a := by
  sorry

lemma spectrum.disjoint_resolventSet
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    Disjoint (spectrum R a) (resolventSet R a) := by
  sorry

lemma spectrum.union_resolventSet_univ
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ∪ resolventSet R a = Set.univ := by
  sorry

lemma spectrum.subset_of_algHom_injective
    {R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (hf : Function.Injective f) (a : A) :
    spectrum R (f a) ⊆ spectrum R a := by
  sorry

lemma spectrum.preimage_resolventSet_eq
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    (fun r : R => algebraMap R A r - a) ⁻¹' {x | IsUnit x} = resolventSet R a := by
  sorry

lemma spectrum.subset_preimage_map_polynomial
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) (p : Polynomial R) :
    spectrum R (Polynomial.aeval a p) ⊆ {r : R | ∃ s ∈ spectrum R a, p.Eval s = r} := by
  sorry

lemma spectrum.map_polynomial_subset_image_eval
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) (p : Polynomial R) :
    spectrum R (Polynomial.aeval a p) ⊆ p.eval '' spectrum R a := by
  sorry

lemma spectrum.image_isUnit_sub_eq_empty
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r : R) (h : IsUnit (algebraMap R A r - a)) :
    spectrum R a ∩ {r} = ∅ := by
  sorry

lemma spectrum.isClosed_of_compact_resolventSet
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) (h : IsClosed (resolventSet R a)) :
    IsOpen (spectrum R a) := by
  sorry

lemma spectrum.mem_closure_resolventSet_boundary
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ closure (resolventSet R a) := by
  sorry

lemma spectrum.mem_of_isClosed_resolventSet_compl
    {R A : Type*} [TopologicalSpace R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) {r : R}
    (hopen : IsOpen (resolventSet R a)) (hr : r ∉ resolventSet R a)
    (hlim : IsClosed ({r} : Set R)) :
    r ∈ spectrum R a := by
  sorry

lemma spectrum.subset_sUnion_polynomialRoots
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ ⋃ p : Polynomial R, {r : R | Polynomial.aeval a p = 0 ∧ p.Eval r = 0} := by
  sorry

lemma spectrum.eq_of_eq_on_resolventSet
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, r ∈ resolventSet R a ↔ r ∈ resolventSet R b) :
    spectrum R a = spectrum R b := by
  sorry

lemma spectrum.le_of_isUnit_sub_le_isUnit_sub
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, IsUnit (algebraMap R A r - b) → IsUnit (algebraMap R A r - a)) :
    spectrum R a ⊆ spectrum R b := by
  sorry

lemma spectrum.eq_of_isUnit_sub_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b)) :
    spectrum R a = spectrum R b := by
  sorry

lemma resolventSet.eq_of_spectrum_eq
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    {a b : A}
    (h : spectrum R a = spectrum R b) :
    resolventSet R a = resolventSet R b := by
  sorry

lemma resolventSet.subset_of_spectrum_subset
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    {a b : A}
    (h : spectrum R a ⊆ spectrum R b) :
    resolventSet R b ⊆ resolventSet R a := by
  sorry

lemma spectrum.inter_resolventSet_eq_empty
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ∩ resolventSet R a = ∅ := by
  sorry

lemma spectrum.ssubset_univ_of_not_isUnit
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : ¬ IsUnit a) :
    spectrum R a ⊂ (Set.univ : Set R) := by
  sorry

lemma resolvent.comp_apply_eq_ringInverse_sub
    {R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (a : A) (r : R) :
    f (spectrum.resolvent a r) = Ring.inverse (algebraMap R B r - f a) := by
  sorry

lemma spectrum.center_subset
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [DecidableEq A]
    (a : A) :
    spectrum R a ⊆ {r : R | algebraMap R A r ∈ Subsemiring.center A} := by
  sorry

lemma spectrum.mem_of_aeval_minpoly_eq_zero
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    [FiniteDimensional R A]
    (a : A) (r : R)
    (h : (minpoly R a).Eval r = 0) :
    r ∈ spectrum R a := by
  sorry

lemma resolvent.injective_on_resolventSet
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) :
    Set.InjOn (spectrum.resolvent a) (resolventSet R a) := by
  sorry

lemma resolvent.continuousOn_resolventSet
    {R A : Type*} [TopologicalSpace R] [NormedRing A]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    ContinuousOn (spectrum.resolvent a) (resolventSet R a) := by
  sorry

lemma resolvent.hasDerivAt_filter
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) (z : 𝕂)
    (hz : z ∈ resolventSet 𝕂 a) :
    ∀ᶠ w in 𝓝 z, HasDerivAt (fun t => spectrum.resolvent a t) (spectrum.resolvent a z ^ 2) w := by
  sorry

lemma spectrum.isClosed_of_proper_resolventSet_open
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) (hopen : IsOpen (resolventSet R a))
    (hproper : resolventSet R a ≠ Set.univ) :
    IsClosed (spectrum R a) := by
  sorry

lemma spectrum.subset_preimage_aeval_eval₂
    {R S A : Type*} [CommSemiring R] [CommSemiring S]
    [Ring A] [Algebra R S] [Algebra R A] [Algebra S A] [IsScalarTower R S A]
    (a : A) :
    spectrum S a ⊆ {s : S | ∃ r : R, r ∈ spectrum R a ∧ algebraMap R S r = s} := by
  sorry

lemma spectrum.mem_of_isEigenvalue
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    {a : A} {v : A} {r : R}
    (hv : v ≠ 0)
    (h : a * v = algebraMap R A r * v) :
    r ∈ spectrum R a := by
  sorry

lemma spectrum.subset_of_isEigenvalue_family
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    {a : A} (V : Set A)
    (hV : ∀ v ∈ V, v ≠ 0 → ∃ r : R, a * v = algebraMap R A r * v) :
    (⋃ v ∈ V, {r : R | ∃ h : v ≠ 0, a * v = algebraMap R A r * v}) ⊆ spectrum R a := by
  sorry

lemma spectrum.mem_of_isRoot_charpoly_matrix
    {R : Type*} [Field R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (r : R)
    (hroot : (Matrix.charpoly A).IsRoot r) :
    r ∈ spectrum R A := by
  sorry

lemma spectrum.subset_roots_charpoly_matrix
    {R : Type*} [Field R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    spectrum R A ⊆ {r : R | (Matrix.charpoly A).IsRoot r} := by
  sorry

lemma spectrum.mul_eq_zero_subset
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a b : A) :
    spectrum R (a * b) ⊆ spectrum R a ∪ spectrum R b := by
  sorry

lemma spectrum.nonempty_of_not_isUnit
    {R A : Type*} [CommRing R] [Nontrivial R] [Ring A] [Algebra R A]
    (a : A) (h : ¬ IsUnit a) :
    (spectrum R a).Nonempty := by
  sorry

lemma spectrum.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = Set.univ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  sorry

lemma resolventSet.eq_empty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = ∅ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  sorry

lemma resolventSet.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = Set.univ ↔ spectrum R a = ∅ := by
  sorry

lemma spectrum.nonempty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A] :
    ∀ a : A, (spectrum R a).Nonempty ↔ resolventSet R a ≠ Set.univ := by
  intro a; sorry

lemma resolventSet.nonempty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A] :
    ∀ a : A, (resolventSet R a).Nonempty ↔ spectrum R a ≠ Set.univ := by
  intro a; sorry

lemma spectrum.image_algEquiv_eq
    {R A B : Type*} [CommSemiring R] [Ring A] [Ring B]
    [Algebra R A] [Algebra R B]
    (e : A ≃ₐ[R] B) (a : A) :
    spectrum R (e a) = spectrum R a := by
  sorry

lemma spectrum.add_mem_add_iff'
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r s : R) :
    r + s ∈ spectrum R (algebraMap R A s + a) ↔ r ∈ spectrum R a := by
  sorry

lemma spectrum.sub_mem_sub_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r s : R) :
    r - s ∈ spectrum R (a - algebraMap R A s) ↔ r ∈ spectrum R a := by
  sorry

lemma spectrum.neg_mem_neg_iff'
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r : R) :
    -r ∈ spectrum R (-a) ↔ r ∈ spectrum R a := by
  sorry

lemma spectrum.smul_mem_smul_iff'
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (c : R) (hc : IsUnit c) (r : R) :
    c * r ∈ spectrum R (algebraMap R A c * a) ↔ r ∈ spectrum R a := by
  sorry

lemma spectrum.mem_scalar_eq
    {𝕜 A : Type*} [Field 𝕜] [Ring A] [Algebra 𝕜 A] [Nontrivial A]
    (a : 𝕜) :
    a ∈ spectrum 𝕜 (algebraMap 𝕜 A a) := by
  sorry

lemma resolventSet.nonempty_of_isUnit
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : IsUnit a) :
    (resolventSet R a).Nonempty := by
  sorry

lemma spectrum.subset_singleton_of_isIdempotent
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) (h : a * a = a) :
    spectrum R a ⊆ {0, 1} := by
  sorry

lemma spectrum.subset_twoPoint
    {𝕜 A : Type*} [Field 𝕜] [Ring A] [Algebra 𝕜 A]
    (a : A) (p q : 𝕜)
    (h : ∀ r ∈ spectrum 𝕜 a, r = p ∨ r = q) :
    spectrum 𝕜 a ⊆ {p, q} := by
  sorry

lemma spectrum.mem_of_minpoly_dvd
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [FiniteDimensional R A]
    (a : A) (r : R)
    (h : (Polynomial.X - Polynomial.C r) ∣ minpoly R a) :
    r ∈ spectrum R a := by
  sorry

lemma spectrum.card_le_dim
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [FiniteDimensional R A]
    (a : A) :
    (spectrum R a).toFinite.toFinset.card ≤ FiniteDimensional.finrank R A := by
  sorry

lemma spectrum.subset_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A} :
    spectrum R a ⊆ spectrum R b ↔
      ∀ r : R, IsUnit (algebraMap R A r - b) → IsUnit (algebraMap R A r - a) := by
  sorry

lemma spectrum.eq_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A} :
    spectrum R a = spectrum R b ↔
      ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := by
  sorry

lemma spectrum.subset_of_commSemiring_hom
    {R S A : Type*} [CommSemiring R] [CommSemiring S]
    [Ring A] [Algebra R A] [Algebra S A]
    (f : R →+* S)
    [Algebra R S] [IsScalarTower R S A]
    (a : A) :
    spectrum S a ⊆ f '' spectrum R a := by
  sorry

lemma spectrum.subset_preimage_of_alg_hom
    {R A B : Type*} [CommSemiring R] [Ring A] [Ring B]
    [Algebra R A] [Algebra R B]
    (f : A →ₐ[R] B) (a : A) :
    spectrum R (f a) ⊆ spectrum R a := by
  sorry

lemma spectrum.eq_of_mul_left_cancel
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (u : Aˣ) (a : A) :
    spectrum R (u * a) = spectrum R a := by
  sorry

lemma spectrum.eq_of_mul_right_cancel
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (u : Aˣ) (a : A) :
    spectrum R (a * u) = spectrum R a := by
  sorry

lemma spectrum.map_star_eq_conj
    {R A : Type*} [IsROrC R] [StarRing A] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R (star a) = IsROrC.conj '' spectrum R a := by
  sorry

lemma spectrum.real_subset_of_starSemiring
    {R A : Type*} [IsROrC R] [StarRing A] [Ring A] [Algebra R A]
    (a : A) (h : IsSelfAdjoint a) :
    spectrum R a ⊆ {z : R | IsROrC.im z = 0} := by
  sorry

lemma spectrum.eq_union_pos_neg_of_selfAdjoint
    {𝕂 A : Type*} [IsROrC 𝕂] [StarRing A] [Ring A] [Algebra 𝕂 A]
    (a : A) (h : IsSelfAdjoint a) :
    spectrum 𝕂 a =
      {z : 𝕂 | IsROrC.re z ≥ 0 ∧ z ∈ spectrum 𝕂 a} ∪
      {z : 𝕂 | IsROrC.re z ≤ 0 ∧ z ∈ spectrum 𝕂 a} := by
  sorry

lemma spectrum.closed_of_compact
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : IsCompact (resolventSet R a)) :
    IsClosed (spectrum R a) := by
  sorry

lemma resolventSet.open_of_closed_spectrum
    {R A : Type*} [TopologicalSpace R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : IsClosed (spectrum R a)) :
    IsOpen (resolventSet R a) := by
  sorry

lemma resolventSet.infinite_of_spectrum_properSubset
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hsub : spectrum R a ⊂ Set.univ) :
    (resolventSet R a).Infinite := by
  sorry

lemma spectrum.infinite_of_resolventSet_properSubset
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Infinite R]
    (a : A) (hsub : resolventSet R a ⊂ Set.univ) :
    (spectrum R a).Infinite := by
  sorry

lemma spectrum.subset_of_compact_resolventSet
    {R A : Type*} [TopologicalSpace R] [T1Space R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hcompact : IsCompact (resolventSet R a)) :
    spectrum R a ⊆ closure (spectrum R a) := by
  sorry

lemma resolventSet.nonempty_of_closed_spectrum
    {R A : Type*} [TopologicalSpace R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hclosed : IsClosed (spectrum R a)) :
    (resolventSet R a).Nonempty ∨ spectrum R a = Set.univ := by
  sorry

lemma spectrum.subset_image_of_resolventSet_injective
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A)
    (h : Set.InjOn (spectrum.resolvent a) (resolventSet R a)) :
    spectrum R a ⊆ (fun r => r) '' spectrum R a := by
  sorry

lemma spectrum.bound_of_polynomialGrowth
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) (C : ℝ) (hC : 0 < C)
    (h : ∀ z : 𝕂, ‖spectrum.resolvent a z‖ ≤ C / (1 + ‖z‖)) :
    spectrum 𝕂 a ⊆ {z : 𝕂 | ‖z‖ ≤ C} := by
  sorry

lemma spectrum.inter_preimage_algHom_subset
    {R A B : Type*} [CommSemiring R] [Ring A] [Ring B]
    [Algebra R A] [Algebra R B]
    (f : A →ₐ[R] B) (a : A) :
    spectrum R a ∩ (fun r : R => r) ⁻¹' spectrum R (f a)
      = spectrum R (f a) := by
  sorry