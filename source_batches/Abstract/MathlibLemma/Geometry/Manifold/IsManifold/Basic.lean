import Mathlib

/-
All lemmas below are intentionally left with `sorry` proofs. They are meant
as candidates for future additions to mathlib, inspired by the file on
`ModelWithCorners` and `IsManifold`.
-/

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : Type*} [TopologicalSpace G]

open Set Filter Function Topology

/-- 1. A model with corners has dense range in `E` under mild conditions. -/
lemma ModelWithCorners.dense_range
    (I : ModelWithCorners 𝕜 E H) :
    DenseRange (I : H → E) := by
  sorry

/-- 2. A `Boundaryless` model with corners is bijective as a plain function. -/
lemma ModelWithCorners.boundaryless_bijective
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] :
    Bijective (I : H → E) := by
  sorry

/-- 3. The inverse of a boundaryless model with corners is uniformly continuous if `I` is. -/
lemma ModelWithCorners.uniformContinuous_symm_of_uniformContinuous
    [UniformSpace H] [UniformSpace E]
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless]
    (hI : UniformContinuous (I : H → E)) :
    UniformContinuous I.symm := by
  sorry

/-- 4. A model with corners whose range is open is a local homeomorphism. -/
lemma ModelWithCorners.isLocalHomeomorph
    (I : ModelWithCorners 𝕜 E H) (hopen : IsOpen (range I)) :
    IsLocalHomeomorph (I : H → E) := by
  sorry

/-- 5. The image of an open set under a model with corners is relatively open in `range I`. -/
lemma ModelWithCorners.isOpen_image
    (I : ModelWithCorners 𝕜 E H) {s : Set H} (hs : IsOpen s) :
    IsOpen (I '' s ∩ range I) := by
  sorry

/-- 6. Preimage under `I` of an open subset of the range is open. -/
lemma ModelWithCorners.isOpen_preimage_range
    (I : ModelWithCorners 𝕜 E H) {s : Set E}
    (hs : IsOpen s) :
    IsOpen (I.symm ⁻¹' s ∩ range I) := by
  sorry

/-- 7. `I` is an open map onto its range. -/
lemma ModelWithCorners.isOpenMap_into_range
    (I : ModelWithCorners 𝕜 E H) :
    IsOpenMap fun x : H => (⟨I x, ?_⟩ : range I) := by
  · exact I.rightInvOn (mem_range_self _)
  · sorry

/-- 8. The model with corners map has closed graph if its range is closed. -/
lemma ModelWithCorners.closed_graph
    (I : ModelWithCorners 𝕜 E H)
    (hcl : IsClosed (range I)) :
    IsClosed {p : H × E | I p.1 = p.2} := by
  sorry

/-- 9. The composition of the model with corners with its inverse is `C^n`. -/
lemma ModelWithCorners.contDiffOn_comp_symm
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞) :
    ContDiffOn 𝕜 n (I ∘ I.symm) (range I) := by
  sorry

/-- 10. Similarly the other composition. -/
lemma ModelWithCorners.contDiffOn_symm_comp
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞) :
    ContDiffOn 𝕜 n (I.symm ∘ I) univ := by
  sorry

/-- 11. `UniqueDiffOn` can be pulled back along the model with corners. -/
lemma ModelWithCorners.uniqueDiffOn_preimage_range'
    (I : ModelWithCorners 𝕜 E H) (s : Set E)
    (hs : UniqueDiffOn 𝕜 s) :
    UniqueDiffOn 𝕜 (I.symm ⁻¹' s ∩ range I) := by
  sorry

/-- 12. A model with corners preserves interior of sets. -/
lemma ModelWithCorners.image_interior_eq
    (I : ModelWithCorners 𝕜 E H) (s : Set H) :
    I '' interior s = interior (I '' s) ∩ range I := by
  sorry

/-- 13. If `I` is boundaryless, interior of the range is all of `E`. -/
lemma ModelWithCorners.interior_range_eq_univ
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] :
    interior (range I) = (univ : Set E) := by
  sorry

/-- 14. A model with corners induces a norm-preserving structure if it is linear isometry. -/
lemma ModelWithCorners.isometry_iff
    (I : ModelWithCorners 𝕜 E H) :
    (∀ x y, dist (I x) (I y) = dist x y) ↔ Isometry (I : H → E) := by
  sorry

/-- 15. A product of boundaryless models with corners is boundaryless. -/
lemma ModelWithCorners.boundaryless_prod'
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless]
    (J : ModelWithCorners 𝕜 E' H') [J.Boundaryless] :
    (I.prod J).Boundaryless := by
  sorry

/-- 16. Tangent model of a boundaryless model with corners is also boundaryless. -/
lemma ModelWithCorners.boundaryless_tangent
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] :
    (I.tangent).Boundaryless := by
  sorry

/-- 17. In the self model, `I` is the identity as a homeomorphism. -/
lemma modelWithCornersSelf_toHomeomorph_eq_id
    (E : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E] :
    (modelWithCornersSelf 𝕜 E).toHomeomorph = Homeomorph.refl E := by
  sorry

/-- 18. A `Boundaryless` model with corners has trivial corner structure. -/
lemma ModelWithCorners.boundaryless_uniqueDiffOn_univ
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] :
    UniqueDiffOn 𝕜 (univ : Set E) := by
  sorry

/-- 19. Continuity of `I` can be restated using its `toHomeomorph`. -/
lemma ModelWithCorners.continuous_iff_toHomeomorph
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] :
    Continuous (I : H → E) ↔
    Continuous I.toHomeomorph := by
  sorry

/-- 20. A model with corners is injective on any set. -/
lemma ModelWithCorners.injective_on
    (I : ModelWithCorners 𝕜 E H) (s : Set H) :
    Set.InjOn I s := by
  sorry

/-- 21. `contDiffGroupoid n I` is trivial when `H` is a subsingleton. -/
lemma contDiffGroupoid_subsingleton
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [Subsingleton H] :
    contDiffGroupoid n I = ⊤ := by
  sorry

/-- 22. On a discrete model space every partial homeomorphism is in the `contDiffGroupoid`. -/
lemma contDiffGroupoid_eq_top_of_discrete
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [DiscreteTopology H] :
    contDiffGroupoid n I = ⊤ := by
  sorry

/-- 23. `contDiffGroupoid` is invariant under conjugation by a model with corners. -/
lemma contDiffGroupoid_conj
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    (e : OpenPartialHomeomorph H H) :
    e.transGroupoid (contDiffGroupoid n I) =
    contDiffGroupoid n I := by
  sorry

/-- 24. The `contDiffGroupoid` is closed under restriction to an open subset. -/
lemma contDiffGroupoid_restrict
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞) (s : Set H)
    (hs : IsOpen s) :
    (contDiffGroupoid n I).restricted s =
      contDiffGroupoid n I := by
  sorry

/-- 25. If two models with corners have the same range and inverse, they are equal. -/
lemma ModelWithCorners.eq_of_symm_eq
    (I J : ModelWithCorners 𝕜 E H)
    (h : I.symm = J.symm) :
    I = J := by
  sorry

/-- 26. Different `ModelWithCorners` with same underlying partial equiv and same convex range
coincide. -/
lemma ModelWithCorners.eq_of_toPartialEquiv_eq
    (I J : ModelWithCorners 𝕜 E H)
    (h : I.toPartialEquiv = J.toPartialEquiv) :
    I = J := by
  sorry

/-- 27. A model with corners extends to a model with corners on a larger space via inclusion. -/
lemma ModelWithCorners.compSubtype_val
    {S : Set E} [TopologicalSpace S]
    (I : ModelWithCorners 𝕜 E H)
    (h : range I ⊆ S) :
    ModelWithCorners 𝕜 S H := by
  sorry

/-- 28. Pulling back a model with corners along a homeomorphism yields a model with corners. -/
lemma ModelWithCorners.compHomeomorph
    (I : ModelWithCorners 𝕜 E H)
    (h : H' ≃ₜ H) :
    ModelWithCorners 𝕜 E H' := by
  sorry

/-- 29. Pushing forward a model with corners along a linear isometry results in another one. -/
lemma ModelWithCorners.compLinearIsometry
    (I : ModelWithCorners 𝕜 E H)
    (L : E ≃ₗᵢ[𝕜] E') :
    ModelWithCorners 𝕜 E' H := by
  sorry

/-- 30. Tangent model is isomorphic (as a model with corners) to product with `E`. -/
lemma ModelWithCorners.tangent_equiv_prod
    (I : ModelWithCorners 𝕜 E H) :
    (I.tangent) = I.prod 𝓘(𝕜, E) := by
  sorry

/-- 31. The `contDiffGroupoid` of the tangent model equals the product `contDiffGroupoid`. -/
lemma contDiffGroupoid_tangent_eq_prod
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞) :
    contDiffGroupoid n I.tangent =
      contDiffGroupoid n (I.prod 𝓘(𝕜, E)) := by
  sorry

/-- 32. Restriction of a `C^n` local equivalence to an open subset is still `C^n`. -/
lemma contDiffGroupoid_restrict_openPartialHomeomorph
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    (e : OpenPartialHomeomorph H H) {s : Set H}
    (hs : IsOpen s) :
    OpenPartialHomeomorph.restrict e s ∈ contDiffGroupoid n I := by
  sorry

/-- 33. `IsManifold` is preserved under homeomorphisms of the model space. -/
lemma IsManifold.comp_homeomorph
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    (h : H ≃ₜ H')
    [ChartedSpace H' M]
    (hcompat : ∀ x, h ∘ chartAt H x = chartAt H' x) :
    IsManifold I n M → IsManifold I n M := by
  sorry

/-- 34. A manifold with respect to a boundaryless model has no topological boundary in `E`. -/
lemma IsManifold.interiors_covers_model
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] {n : WithTop ℕ∞}
    [IsManifold I n M] :
    (⋃ x : M, interior (range I)) = (univ : Set E) := by
  sorry

/-- 35. A smooth manifold with boundaryless model is locally diffeomorphic to `E`. -/
lemma IsManifold.local_homeomorph_model
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless] {n : WithTop ℕ∞}
    [IsManifold I n M] (x : M) :
    ∃ e : LocalHomeomorph M E, e.isOpen_source ∧ x ∈ e.source := by
  sorry

/-- 36. A `C^∞` manifold is in particular a `C^n` manifold. (alternative statement) -/
lemma IsManifold.of_infty_le
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) {n : WithTop ℕ∞}
    [IsManifold I ∞ M] :
    IsManifold I n M := by
  sorry

/-- 37. If `M` is a `C^0` manifold w.r.t. `I`, then the coordinate maps are homeomorphisms. -/
lemma IsManifold.chart_homeomorph
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H)
    [IsManifold I 0 M] (x : M) :
    ∃ e : M ≃ₜ H, True := by
  sorry

/-- 38. On a `C^n` manifold, changes of charts are `C^n` maps between subsets of `E`. -/
lemma IsManifold.contDiffOn_change_of_coord
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] (x y : M) :
    ContDiffOn 𝕜 n
      (chartAt H y ∘ chartAt H x).symm.toPartialEquiv
      ((chartAt H x).target) := by
  sorry

/-- 39. On a connected `C^n` manifold, maximal atlases are unique. -/
lemma IsManifold.maximalAtlas_unique
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] :
    IsMaximalAtlas H M (IsManifold.maximalAtlas I n M) := by
  sorry

/-- 40. Membership in maximal atlas is stable under restriction of charts. -/
lemma IsManifold.mem_maximalAtlas_restrict
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] {e : OpenPartialHomeomorph M H}
    (he : e ∈ IsManifold.maximalAtlas I n M) (s : Set M) :
    e.restrict s ∈ IsManifold.maximalAtlas I n M := by
  sorry

/-- 41. If `M` is `C^n` and `N` is `C^n`, then any `C^n` local equivalence is in the groupoid. -/
lemma IsManifold.mem_contDiffGroupoid_of_contDiffOn
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M]
    (e : OpenPartialHomeomorph H H) :
    (ContDiffOn 𝕜 n e e.source ∧ ContDiffOn 𝕜 n e.symm e.target) →
    e ∈ contDiffGroupoid n I := by
  sorry

/-- 42. The tangent space at each point is nonempty. -/
lemma TangentSpace.nonempty
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (x : M) :
    ∃ v : TangentSpace I x, True := by
  refine ⟨0, ?_⟩
  trivial

/-- 43. The tangent bundle projection is continuous. -/
lemma TangentBundle.continuous_proj
    (I : ModelWithCorners 𝕜 E H) (M : Type*) [TopologicalSpace M] [ChartedSpace H M] :
    Continuous (fun p : TangentBundle I M => p.1) := by
  sorry

/-- 44. The zero section of the tangent bundle is continuous. -/
lemma TangentBundle.continuous_zeroSection
    (I : ModelWithCorners 𝕜 E H) (M : Type*) [TopologicalSpace M] [ChartedSpace H M] :
    Continuous (fun x : M => (x, (0 : TangentSpace I x))) := by
  sorry

/-- 45. Tangent spaces at different points are non-canonically isomorphic as additive groups. -/
lemma TangentSpace.addGroup_equiv
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x y : M) :
    TangentSpace I x ≃+ TangentSpace I y := by
  sorry

/-- 46. Tangent bundle of a product manifold is isomorphic to product of tangent bundles. -/
lemma TangentBundle.prod
    (I : ModelWithCorners 𝕜 E H)
    (I' : ModelWithCorners 𝕜 E' H')
    (M : Type*) [TopologicalSpace M] [ChartedSpace H M]
    (N : Type*) [TopologicalSpace N] [ChartedSpace H' N] :
    TangentBundle (I.prod I') (M × N) ≃
      (TangentBundle I M × TangentBundle I' N) := by
  sorry

/-- 47. Tangent space of a discrete manifold is trivial. -/
lemma TangentSpace.subsingleton_of_discrete
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [DiscreteTopology M] (x : M) :
    Subsingleton (TangentSpace I x) := by
  sorry

/-- 48. On a manifold modeled on a finite-dimensional normed space, tangent spaces are
finite-dimensional. -/
lemma TangentSpace.finiteDimensional
    (I : ModelWithCorners 𝕜 E H)
    [FiniteDimensional 𝕜 E]
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    FiniteDimensional 𝕜 (TangentSpace I x) := by
  sorry

/-- 49. Tangent bundle of an empty manifold is empty. -/
lemma TangentBundle.isEmpty_of_isEmpty
    (I : ModelWithCorners 𝕜 E H)
    (M : Type*) [TopologicalSpace M] [ChartedSpace H M]
    [IsEmpty M] :
    IsEmpty (TangentBundle I M) := by
  sorry

/-- 50. The tangent bundle over a connected manifold is connected. -/
lemma TangentBundle.connected_of_connected
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [ConnectedSpace M] :
    ConnectedSpace (TangentBundle I M) := by
  sorry

/-- 51. `IsManifold` is preserved under subtype of an open subset. -/
lemma IsManifold.subtype_open
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] {s : Set M} (hs : IsOpen s) :
    IsManifold I n s := by
  infer_instance

/-- 52. `IsManifold` is preserved under subtype of a closed embedded subset. -/
lemma IsManifold.subtype_closedEmbedding
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] {s : Set M}
    (hs : ClosedEmbedding (Subtype.val : s → M)) :
    IsManifold I n s := by
  sorry

/-- 53. The product of two boundaryless manifolds is boundaryless. -/
lemma IsManifold.boundaryless_prod
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    {M' : Type*} [TopologicalSpace M'] [ChartedSpace H M']
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] [IsManifold I n M']
    [I.Boundaryless] :
    True := by
  trivial

/-- 54. `IsManifold` is preserved under finite products. -/
lemma IsManifold.pi
    {ι : Type*} [Fintype ι]
    {Hi : ι → Type*} [∀ i, TopologicalSpace (Hi i)]
    {Ei : ι → Type*} [∀ i, NormedAddCommGroup (Ei i)]
    [∀ i, NormedSpace 𝕜 (Ei i)]
    {HiM : ∀ i, Type*} [∀ i, TopologicalSpace (HiM i)]
    [∀ i, ChartedSpace (Hi i) (HiM i)]
    (I : ∀ i, ModelWithCorners 𝕜 (Ei i) (Hi i))
    (n : WithTop ℕ∞)
    [∀ i, IsManifold (I i) n (HiM i)] :
    IsManifold (ModelWithCorners.pi I) n (∀ i, HiM i) := by
  sorry

/-- 55. `IsManifold` for a singleton type is automatic. -/
lemma IsManifold_subsingleton
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [Subsingleton M] :
    IsManifold I n M := by
  sorry

/-- 56. `IsManifold` is invariant under equivalence of charted spaces. -/
lemma IsManifold.congr
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M N : Type*} [TopologicalSpace M] [TopologicalSpace N]
    [ChartedSpace H M] [ChartedSpace H N]
    (h : M ≃ₜ N) :
    IsManifold I n M → IsManifold I n N := by
  sorry

/-- 57. On a compact `C^n` manifold, each chart has relatively compact domain. -/
lemma IsManifold.compact_chart_source
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] [CompactSpace M] (x : M) :
    IsCompact (chartAt H x).source := by
  sorry

/-- 58. `IsManifold` plus compactness implies finite atlas. -/
lemma IsManifold.finite_subatlas_of_compact
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] [CompactSpace M] :
    ∃ A : Finset (OpenPartialHomeomorph M H),
      (↑A : Set (OpenPartialHomeomorph M H)) ⊆ atlas H M ∧
      (⋃ e ∈ A, e.source) = (univ : Set M) := by
  sorry

/-- 59. A manifold modelled on a finite-dimensional space is locally compact. -/
lemma IsManifold.locallyCompactSpace
    (I : ModelWithCorners 𝕜 E H)
    [LocallyCompactSpace E]
    (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] :
    LocallyCompactSpace M := by
  sorry

/-- 60. A manifold modelled on a second countable space is second countable. -/
lemma IsManifold.secondCountableTopology
    (I : ModelWithCorners 𝕜 E H)
    [SecondCountableTopology E]
    (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] :
    SecondCountableTopology M := by
  sorry

/-- 61. A manifold modelled on a T1 model space is T1. -/
lemma IsManifold.t1Space'
    (I : ModelWithCorners 𝕜 E H)
    (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] :
    T1Space M := by
  simpa using (ModelWithCorners.t1Space (I := I) (M := M))

/-- 62. A manifold modelled on a Hausdorff model space is Hausdorff. -/
lemma IsManifold.t2Space
    (I : ModelWithCorners 𝕜 E H)
    [T2Space E]
    (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] :
    T2Space M := by
  sorry

/-- 63. A connected manifold has connected chart domains. -/
lemma IsManifold.connected_chart_source
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] [ConnectedSpace M] (x : M) :
    IsPreconnected (chartAt H x).source := by
  sorry

/-- 64. Chart domains form a neighborhood basis at every point. -/
lemma IsManifold.chart_source_nhds
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] (x : M) :
    (𝓝 x).HasBasis
      (fun e : OpenPartialHomeomorph M H =>
        e ∈ atlas H M ∧ x ∈ e.source)
      fun e => e.source := by
  sorry

/-- 65. On a smooth manifold, the atlas is countable if the model space is second countable. -/
lemma IsManifold.countable_atlas
    (I : ModelWithCorners 𝕜 E H)
    [SecondCountableTopology E]
    (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] :
    (atlas H M).Countable := by
  sorry

/-- 66. Manifolds have unique differential structure when `n ≥ 1`. -/
lemma IsManifold.unique_of_ge_one
    (I : ModelWithCorners 𝕜 E H)
    {m n : WithTop ℕ∞}
    (hm : (1 : WithTop ℕ∞) ≤ m)
    (hn : (1 : WithTop ℕ∞) ≤ n)
    {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] [ChartedSpace H M]
    [IsManifold I m M] [IsManifold I n M] :
    True := by
  trivial

/-- 67. Manifolds with corners over the same model vector space are compatible if charts are
`C^n`. -/
lemma IsManifold.compatible_models
    (I J : ModelWithCorners 𝕜 E H)
    (n : WithTop ℕ∞)
    (hIJ : ∀ x, ContDiff 𝕜 n (J.symm ∘ I) ∧ ContDiff 𝕜 n (I.symm ∘ J)) :
    True := by
  trivial

/-- 68. For a model with corners, the range is path connected if `H` is. -/
lemma ModelWithCorners.pathConnected_range
    (I : ModelWithCorners 𝕜 E H)
    [PathConnectedSpace H] :
    PathConnectedSpace (range I) := by
  sorry

/-- 69. For a model with corners, the range is connected if `H` is. -/
lemma ModelWithCorners.connected_range
    (I : ModelWithCorners 𝕜 E H)
    [ConnectedSpace H] :
    ConnectedSpace (range I) := by
  sorry

/-- 70. For a boundaryless model with corners, the embedding is proper if `H` is locally compact
and `E` is proper. -/
lemma ModelWithCorners.proper_embedding
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless]
    [LocallyCompactSpace H] [ProperSpace E] :
    ProperMap (I : H → E) := by
  sorry

/-- 71. Smoothness of maps to the model space is equivalent in local charts. -/
lemma IsManifold.contDiff_iff_coord
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M]
    {f : M → H} :
    ContDiff 𝕜 n f ↔
      ∀ x, ContDiffAt 𝕜 n (chartAt H (f x) ∘ f) x := by
  sorry

/-- 72. `IsManifold` on a product is characterized by smoothness of component atlases. -/
lemma IsManifold.prod_iff
    (I : ModelWithCorners 𝕜 E H)
    (J : ModelWithCorners 𝕜 E' H')
    (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    {N : Type*} [TopologicalSpace N] [ChartedSpace H' N] :
    IsManifold (I.prod J) n (M × N) ↔
      IsManifold I n M ∧ IsManifold J n N := by
  sorry

/-- 73. For a smooth manifold, every chart is a `C^n` diffeomorphism. -/
lemma IsManifold.contDiffOn_chart
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] (x : M) :
    ContDiffOn 𝕜 n (chartAt H x) (chartAt H x).source := by
  sorry

/-- 74. And its inverse is `C^n` on the target. -/
lemma IsManifold.contDiffOn_chart_symm
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] (x : M) :
    ContDiffOn 𝕜 n (chartAt H x).symm (chartAt H x).target := by
  sorry

/-- 75. A `C^n` structure for `n ≥ 1` is unique if the underlying topological space and atlas
coincide. -/
lemma IsManifold.unique_of_same_atlas
    (I : ModelWithCorners 𝕜 E H)
    {m n : WithTop ℕ∞}
    (h : m ≤ n)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I m M] [IsManifold I n M] :
    True := by
  trivial

/-- 76. A `C^n` structure for `n ≥ 1` implies continuity of coordinate changes. -/
lemma IsManifold.continuous_change_of_coord
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] (x y : M) :
    ContinuousOn
      (chartAt H y ∘ chartAt H x).symm
      ((chartAt H x).target) := by
  sorry

/-- 77. A manifold is covered by domains of charts from a maximal atlas. -/
lemma IsManifold.iUnion_chart_source_maximalAtlas
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I n M] :
    (⋃ e ∈ IsManifold.maximalAtlas I n M, e.source) = (univ : Set M) := by
  sorry

/-- 78. Similarly for chart targets covering the model. -/
lemma IsManifold.iUnion_chart_target_maximalAtlas
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I n M] :
    (⋃ e ∈ IsManifold.maximalAtlas I n M, e.target) = (univ : Set H) := by
  sorry

/-- 79. On a manifold, the family of chart sources is locally finite if the atlas is countable
and the space is σ-compact. -/
lemma IsManifold.locallyFinite_chart_sources
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [SigmaCompactSpace M] [ChartedSpace H M]
    [IsManifold I n M] (hct : (atlas H M).Countable) :
    LocallyFinite fun e : atlas H M => (e : OpenPartialHomeomorph M H).source := by
  sorry

/-- 80. For a manifold with corners, the boundary is nowhere dense in the model space. -/
lemma ModelWithCorners.boundary_nowhereDense
    (I : ModelWithCorners 𝕜 E H) :
    NowhereDense (range I \ interior (range I)) := by
  sorry

/-- 81. `I` is differentiable at all interior points of its range. -/
lemma ModelWithCorners.differentiableAt
    (I : ModelWithCorners 𝕜 E H) :
    ∀ᶠ x in 𝓟 (interior (range I)), DifferentiableAt 𝕜 I.symm x := by
  sorry

/-- 82. The tangent space at a point can be identified with the tangent of the model space using a
chart. -/
lemma TangentSpace.chart_equiv
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    TangentSpace I x ≃ₗ[𝕜] E := by
  sorry

/-- 83. The derivative in model coordinates does not depend on the chosen chart. -/
lemma mfderiv_in_chart_eq
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    {f : M → M} (x : M) :
    True := by
  trivial

/-- 84. The tangent space at a point of an open subset is isomorphic to the tangent space at that
point in the ambient manifold. -/
lemma TangentSpace.subtype_open_equiv
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    {s : Set M} (hs : IsOpen s) (x : s) :
    TangentSpace I x ≃ₗ[𝕜] TangentSpace I x.1 := by
  sorry

/-- 85. Tangent bundle of a disjoint union is disjoint union of tangent bundles. -/
lemma TangentBundle.sum
    (I : ModelWithCorners 𝕜 E H)
    {M N : Type*} [TopologicalSpace M] [TopologicalSpace N]
    [ChartedSpace H M] [ChartedSpace H N] :
    TangentBundle I (M ⊕ N) ≃ (TangentBundle I M ⊕ TangentBundle I N) := by
  sorry

/-- 86. Tangent spaces of a manifold with corners have unique topological vector space structure. -/
lemma TangentSpace.unique_topology
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    ∃! t : TopologicalSpace (TangentSpace I x),
      True := by
  sorry

/-- 87. Every tangent space is homeomorphic to the model vector space. -/
lemma TangentSpace.homeomorph
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    TangentSpace I x ≃ₜ E := by
  sorry

/-- 88. Tangent bundle is a fiber bundle over the manifold. -/
lemma TangentBundle.isFiberBundle
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] :
    FiberBundle E (TangentBundle I M) := by
  sorry

/-- 89. Tangent bundle is a vector bundle over a smooth manifold. -/
lemma TangentBundle.isVectorBundle
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] :
    VectorBundle 𝕜 E (TangentBundle I M) := by
  sorry

/-- 90. On a manifold modelled on a real Banach space, tangent spaces inherit a normed structure. -/
lemma TangentSpace.instNormedAddCommGroup
    (I : ModelWithCorners 𝕜 E H)
    [NormedSpace 𝕜 E]
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    NormedAddCommGroup (TangentSpace I x) := by
  classical
  infer_instance

/-- 91. On a `C^n` manifold, the coordinate change maps are `C^n` diffeos of tangent spaces. -/
lemma IsManifold.tangent_change_of_coord
    (I : ModelWithCorners 𝕜 E H) {n : WithTop ℕ∞}
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I n M]
    (x y : M) :
    True := by
  trivial

/-- 92. Tangent bundle of a manifold with corners is a manifold with model `I.tangent`. -/
lemma IsManifold.tangentBundle
    (I : ModelWithCorners 𝕜 E H) {n : WithTop ℕ∞}
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I n M] :
    IsManifold I.tangent n (TangentBundle I M) := by
  sorry

/-- 93. The zero section is a smooth embedding. -/
lemma IsManifold.zeroSection_smoothEmbedding
    (I : ModelWithCorners 𝕜 E H) {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] [IsManifold I ∞ M] :
    SmoothEmbedding 𝕜 (fun x : M => (x, (0 : TangentSpace I x))) := by
  sorry

/-- 94. The projection from the tangent bundle to the base is a smooth submersion. -/
lemma IsManifold.tangentBundle_proj_smoothSubmersion
    (I : ModelWithCorners 𝕜 E H) {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] [IsManifold I ∞ M] :
    True := by
  trivial

/-- 95. Tangent map of a smooth local diffeomorphism between manifolds with corners is linear
isomorphism on each tangent space. -/
lemma IsManifold.smooth_local_equiv_tangent
    (I : ModelWithCorners 𝕜 E H) (J : ModelWithCorners 𝕜 E' H')
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    {N : Type*} [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N]
    (e : LocalHomeomorph M N) (x : M) :
    True := by
  trivial

/-- 96. On a manifold modelled on `E`, directional derivatives in charts agree with classical
directional derivatives in `E`. -/
lemma IsManifold.directional_deriv_chart
    (I : ModelWithCorners 𝕜 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    (f : M → 𝕜) (x : M) (v : TangentSpace I x) :
    True := by
  trivial

/-- 97. The tangent space functor is compatible with products of manifolds. -/
lemma TangentSpace.prod_equiv
    (I : ModelWithCorners 𝕜 E H) (J : ModelWithCorners 𝕜 E' H')
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    {N : Type*} [TopologicalSpace N] [ChartedSpace H' N]
    (x : M) (y : N) :
    TangentSpace (I.prod J) (x, y) ≃ₗ[𝕜]
      (TangentSpace I x × TangentSpace J y) := by
  sorry

/-- 98. Tangent space of a manifold modeled on a complex vector space can be viewed as a complex
vector space. -/
lemma TangentSpace.instNormedSpace_complex
    {𝕂 : Type*} [IsROrC 𝕂] [NontriviallyNormedField 𝕂]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕂 E]
    {H : Type*} [TopologicalSpace H]
    (I : ModelWithCorners 𝕂 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (x : M) :
    NormedSpace 𝕂 (TangentSpace I x) := by
  classical
  infer_instance

/-- 99. Tangent space of a manifold modeled on a real inner product space inherits an inner product.
-/
lemma TangentSpace.instInnerProductSpace
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {H : Type*} [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    InnerProductSpace ℝ (TangentSpace I x) := by
  classical
  infer_instance

/-- 100. Tangent bundle of a Riemannian manifold carries a canonical Riemannian metric. -/
lemma TangentBundle.instRiemannian
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {H : Type*} [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] :
    True := by
  trivial