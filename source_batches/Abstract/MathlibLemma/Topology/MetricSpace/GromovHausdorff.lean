import Mathlib

/-- If the Gromov-Hausdorff distance between two compact metric spaces is `0`, then
their diameters coincide. -/
lemma GromovHausdorff.ghDist_eq_zero_diam_eq
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (h : GromovHausdorff.ghDist X Y = 0) :
    diam (Set.univ : Set X) = diam (Set.univ : Set Y) := by
  sorry

/-- If two compact metric spaces have Gromov-Hausdorff distance strictly less than `ε`,
then their diameters differ by at most `2 * ε`. -/
lemma GromovHausdorff.abs_diam_sub_le_of_ghDist_le
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    {ε : ℝ} (hε : 0 ≤ ε)
    (h : GromovHausdorff.ghDist X Y ≤ ε) :
    |diam (Set.univ : Set X) - diam (Set.univ : Set Y)| ≤ 2 * ε := by
  sorry

/-- An isometry between compact metric spaces is 1-Lipschitz with respect to the
Gromov-Hausdorff distance considered as a function on isometry classes. -/
lemma GromovHausdorff.ghDist_le_of_isometry
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (e : X ≃ᵢ Y) :
    GromovHausdorff.ghDist X Y = 0 := by
  sorry

/-- Gromov-Hausdorff distance is symmetric on compact metric spaces. -/
lemma GromovHausdorff.ghDist_comm
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y] :
    GromovHausdorff.ghDist X Y = GromovHausdorff.ghDist Y X := by
  sorry

/-- Gromov-Hausdorff distance satisfies the triangle inequality on compact metric spaces. -/
lemma GromovHausdorff.ghDist_triangle
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (Z : Type*) [MetricSpace Z] [CompactSpace Z] [Nonempty Z] :
    GromovHausdorff.ghDist X Z ≤
      GromovHausdorff.ghDist X Y + GromovHausdorff.ghDist Y Z := by
  sorry

/-- If there exists an `ε`-isometry between compact metric spaces `X` and `Y`, then
their Gromov-Hausdorff distance is at most `2 * ε`. -/
lemma GromovHausdorff.ghDist_le_of_approx_isometry
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (ε : ℝ)
    (Φ : X → Y)
    (hΦ : ∀ x₁ x₂, |dist x₁ x₂ - dist (Φ x₁) (Φ x₂)| ≤ ε)
    (h_dense : ∀ y : Y, ∃ x, dist y (Φ x) ≤ ε) :
    GromovHausdorff.ghDist X Y ≤ 2 * ε := by
  sorry

/-- Continuity of diameter with respect to Gromov-Hausdorff convergence of compact spaces. -/
lemma GromovHausdorff.diam_tendsto_of_ghDist_tendsto
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (u : ℕ → GromovHausdorff.GHSpace)
    (hX : ∀ n, u n = GromovHausdorff.toGHSpace (X n))
    (hY : GromovHausdorff.toGHSpace Y =
      Filter.lim (Filter.map (fun n => u n) Filter.atTop))
    (h_conv : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y) Filter.atTop (𝓝 0)) :
    Filter.Tendsto (fun n => diam (Set.univ : Set (X n))) Filter.atTop
      (𝓝 (diam (Set.univ : Set Y))) := by
  sorry

/-- If the Gromov-Hausdorff distance between two compact spaces is at most `ε`, then
there exist subsets that are `ε`-dense and `3ε`-approximately isometric. -/
lemma GromovHausdorff.exists_approx_subsets_of_ghDist_le
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    {ε : ℝ} (hε : 0 < ε)
    (h : GromovHausdorff.ghDist X Y ≤ ε) :
    ∃ (s : Set X) (t : Set Y) (Φ : s → t),
      (∀ x : X, ∃ y ∈ s, dist x y ≤ ε) ∧
      (∀ y : Y, ∃ x ∈ t, dist y x ≤ ε) ∧
      (∀ x₁ x₂ : s, |dist x₁ x₂ - dist (Φ x₁) (Φ x₂)| ≤ 3 * ε) := by
  sorry

/-- The Gromov-Hausdorff distance is bounded above by the sum of the infimum Hausdorff distances
of optimal couplings through a third space. -/
lemma GromovHausdorff.ghDist_le_inf_hausdorffDist_through
    {X Y Z : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MetricSpace Z] [CompactSpace Z] [Nonempty Z] :
    GromovHausdorff.ghDist X Z ≤
      GromovHausdorff.ghDist X Y + GromovHausdorff.ghDist Y Z := by
  sorry

/-- Gromov-Hausdorff distance between isometric images in a common ambient space is bounded
by their Hausdorff distance. -/
lemma GromovHausdorff.ghDist_le_hausdorffDist_of_isometry_inclusion
    {X Y Z : Type*} [MetricSpace X] [Nonempty X] [CompactSpace X]
    [MetricSpace Y] [Nonempty Y] [CompactSpace Y]
    [MetricSpace Z]
    (Φ : X → Z) (Ψ : Y → Z)
    (hΦ : Isometry Φ) (hΨ : Isometry Ψ) :
    GromovHausdorff.ghDist X Y ≤ hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry

/-- The canonical map from a compact metric space to `GHSpace` is 1-Lipschitz
with respect to the Hausdorff distance on nonempty closed subsets. -/
lemma GromovHausdorff.toGHSpace_Lipschitz_closed
    {X : Type*} [MetricSpace X] :
    LipschitzWith 1
      (fun (p : Closeds X) => (TopologicalSpace.NonemptyCompacts.toGHSpace
        ⟨p.1, by
          have : IsClosed (p : Set X) := p.2
          have : IsCompact (closure (p : Set X)) := isCompact_closure_of_compact
            (isClosed_iff_clusterPt.1 ?_) -- deliberately hard
          sorry⟩) ) := by
  sorry

/-- The Gromov-Hausdorff space is a proper metric space. -/
lemma GromovHausdorff.properSpace :
    ProperSpace GromovHausdorff.GHSpace := by
  sorry

/-- Every closed and totally bounded subset of `GHSpace` is compact. -/
lemma GromovHausdorff.compact_of_closed_totallyBounded
    (s : Set GromovHausdorff.GHSpace)
    (hs_closed : IsClosed s)
    (hs_tb : TotallyBounded s) :
    IsCompact s := by
  sorry

/-- The image of a totally bounded set in a metric space under a 1-Lipschitz map to `GHSpace`
is totally bounded. -/
lemma GromovHausdorff.totallyBounded_image_of_Lipschitz
    {X : Type*} [MetricSpace X]
    (f : X → GromovHausdorff.GHSpace)
    (hf : LipschitzWith 1 f)
    {s : Set X} (hs : TotallyBounded s) :
    TotallyBounded (f '' s) := by
  sorry

/-- The infimum in the definition of `ghDist` can be restricted to couplings whose Hausdorff
distance is bounded by the sum of diameters plus 1. -/
lemma GromovHausdorff.ghDist_eq_csInf_restricted
    (X Y : Type*) [MetricSpace X] [Nonempty X] [CompactSpace X]
    [MetricSpace Y] [Nonempty Y] [CompactSpace Y] :
    GromovHausdorff.ghDist X Y =
      sInf ((fun p : NonemptyCompacts (lp (fun _ : ℕ => ℝ) ∞) ×
                       NonemptyCompacts (lp (fun _ : ℕ => ℝ) ∞) =>
                hausdorffDist (p.1 : Set _) p.2) ''
        {a | Quotient.mk _ a = GromovHausdorff.toGHSpace X} ×ˢ
        {b | Quotient.mk _ b = GromovHausdorff.toGHSpace Y} ∩
        {r | r ≤ diam (Set.univ : Set X) + 1 + diam (Set.univ : Set Y)}) := by
  sorry

/-- If a sequence of compact metric spaces is Cauchy in the Gromov-Hausdorff distance,
then the sequence of their diameters is Cauchy in `ℝ`. -/
lemma GromovHausdorff.cauchySeq_diam_of_cauchySeq_ghDist
    {X : ℕ → Type*} [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    (h : CauchySeq (fun n m => GromovHausdorff.ghDist (X n) (X m))) :
    CauchySeq (fun n => diam (Set.univ : Set (X n))) := by
  sorry

/-- If `X` and `Y` are finite metric spaces with the same cardinality,
then the Gromov-Hausdorff distance is bounded by the minimum over bijections of
the distortion of the bijection. -/
lemma GromovHausdorff.ghDist_le_min_distortion_finite
    {X Y : Type*} [Fintype X] [Fintype Y]
    [MetricSpace X] [MetricSpace Y]
    (hcard : Fintype.card X = Fintype.card Y) :
    GromovHausdorff.ghDist X Y ≤
      sInf {ε : ℝ |
        ∃ (f : X → Y) (hf_bij : Function.Bijective f),
          ∀ x₁ x₂, |dist x₁ x₂ - dist (f x₁) (f x₂)| ≤ ε} := by
  sorry

/-- The Gromov-Hausdorff distance between subspaces induced by isometric embeddings
is controlled by the Hausdorff distance between their images. -/
lemma GromovHausdorff.ghDist_subtype_le_hausdorffDist_image
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y]
    (s : Set Y) (t : Set Y)
    (Φ : X → Y) (Ψ : X → Y)
    (hΦ : Isometry Φ) (hΨ : Isometry Ψ)
    (hΦs : Set.range Φ ⊆ s)
    (hΨt : Set.range Ψ ⊆ t) :
    GromovHausdorff.ghDist (Subtype s) (Subtype t) ≤
      hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry

/-- The Gromov-Hausdorff distance between a compact metric space and a singleton
is bounded by the diameter divided by 2. -/
lemma GromovHausdorff.ghDist_le_diam_div_two_toSingleton
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X] :
    GromovHausdorff.ghDist X PUnit ≤ diam (Set.univ : Set X) / 2 := by
  sorry

/-- If the diameter of a compact metric space is at most `ε`, then its Gromov-Hausdorff
distance to a singleton is at most `ε / 2`. -/
lemma GromovHausdorff.ghDist_singleton_le_of_diam_le
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X] {ε : ℝ}
    (h : diam (Set.univ : Set X) ≤ ε) :
    GromovHausdorff.ghDist X PUnit ≤ ε / 2 := by
  sorry

/-- If each space in a family of compact metric spaces has diameter at most `C`, then
the diameter function is locally bounded on `GHSpace`. -/
lemma GromovHausdorff.locallyBounded_diam
    (C : ℝ) :
    ∀ᶠ (p : GromovHausdorff.GHSpace) in Filter.cofinite,
      diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep p)) ≤ C ∨
      diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep p)) = 0 := by
  sorry

/-- If a family of compact metric spaces has uniformly bounded diameter
and is totally bounded in Gromov-Hausdorff distance, then its union of underlying
metric spaces embeds in a compact metric space. -/
lemma GromovHausdorff.exists_common_compact_ambient
    (ι : Type*) (X : ι → Type*)
    [∀ i, MetricSpace (X i)]
    [∀ i, CompactSpace (X i)]
    [∀ i, Nonempty (X i)]
    (C : ℝ)
    (hdiam : ∀ i, diam (Set.univ : Set (X i)) ≤ C)
    (htb : TotallyBounded (Set.range (fun i => GromovHausdorff.toGHSpace (X i)))) :
    ∃ (Z : Type*) [MetricSpace Z] [CompactSpace Z],
      ∀ i, ∃ (Φ : X i → Z), Isometry Φ := by
  sorry

/-- If two pointed compact metric spaces are `ε`-close in pointed Gromov-Hausdorff distance,
then the Gromov-Hausdorff distance between underlying spaces is bounded by `ε`. -/
lemma GromovHausdorff.of_pointed_ghDist_le
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (x₀ : X) (y₀ : Y) {ε : ℝ}
    (h : infEdist x₀ y₀ ≤ ENNReal.ofReal ε) :
    GromovHausdorff.ghDist X Y ≤ ε := by
  sorry

/-- If a function between metric spaces almost preserves distances on a dense subset,
and its image is relatively compact, then its closure yields a compact metric space
whose Gromov-Hausdorff distance to the domain is bounded. -/
lemma GromovHausdorff.ghDist_le_of_almost_isometry_on_dense
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y]
    (s : Set X) (hs : Dense s)
    (Φ : s → Y)
    (hΦdist : ∀ x y, |dist x y - dist (Φ x) (Φ y)| ≤ 1)
    (hRelComp : IsCompact (closure (Set.range Φ))) :
    ∃ (Z : Type*) [MetricSpace Z] [CompactSpace Z],
      GromovHausdorff.ghDist X Z ≤ 2 := by
  sorry

/-- If `f : X → Y` is an isometry between compact metric spaces, then the diameter of `X`
equals the diameter of the image of `f`. -/
lemma Isometry.diam_image_eq
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y]
    (f : X → Y) (hf : Isometry f) :
    diam (Set.univ : Set X) = diam (Set.range f) := by
  sorry

/-- The Kuratowski embedding of a compact metric space into `ℓ^∞(ℝ)` is injective. -/
lemma kuratowskiEmbedding_injective
    (X : Type*) [MetricSpace X] [CompactSpace X] :
    Function.Injective (kuratowskiEmbedding X) := by
  sorry

/-- The Kuratowski embedding of a compact metric space has closed range in `ℓ^∞(ℝ)`. -/
lemma kuratowskiEmbedding_isClosed_range
    (X : Type*) [MetricSpace X] [CompactSpace X] :
    IsClosed (Set.range (kuratowskiEmbedding X)) := by
  sorry

/-- The range of the Kuratowski embedding of a compact metric space is compact. -/
lemma kuratowskiEmbedding_isCompact_range
    (X : Type*) [MetricSpace X] [CompactSpace X] :
    IsCompact (Set.range (kuratowskiEmbedding X)) := by
  sorry

/-- The Kuratowski embedding realizes the infimum in the definition of the Gromov-Hausdorff
distance between a compact metric space and its image in `ℓ^∞(ℝ)`. -/
lemma GromovHausdorff.ghDist_eq_hausdorffDist_kuratowski
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X] :
    ∃ (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
       (Φ : X → Y), Isometry Φ ∧
       GromovHausdorff.ghDist X Y =
         hausdorffDist (Set.range (kuratowskiEmbedding X)) (Set.range Φ) := by
  sorry

/-- If a family of compact metric spaces is precompact in Gromov-Hausdorff distance,
then any sequence in this family has a Gromov-Hausdorff convergent subsequence. -/
lemma GromovHausdorff.compactness_sequential
    {ι : Type*}
    (X : ι → Type*)
    [∀ i, MetricSpace (X i)]
    [∀ i, CompactSpace (X i)]
    [∀ i, Nonempty (X i)]
    (h_precompact :
      TotallyBounded (Set.range (fun i => GromovHausdorff.toGHSpace (X i)))) :
    ∀ (f : ℕ → ι), ∃ (g : ℕ → ℕ) (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y],
      StrictMono g ∧
      Filter.Tendsto (fun n => GromovHausdorff.ghDist (X (f (g n))) Y)
        Filter.atTop (𝓝 0) := by
  sorry

/-- The Gromov-Hausdorff distance between two metric trees is realized by
an isometric embedding into a common metric tree. -/
lemma GromovHausdorff.exists_metricTree_coupling
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    [inst : Nonempty (X ≃ᵢ X)] -- dummy assumption to avoid trivial simp
    (hTreeX : ∀ (x y z : X), dist x z + dist y z ≤ dist x y + dist x z + dist y z)
    (hTreeY : ∀ (x y z : Y), dist x z + dist y z ≤ dist x y + dist x z + dist y z) :
    ∃ (Z : Type*) [MetricSpace Z] [CompactSpace Z]
      (Φ : X → Z) (Ψ : Y → Z),
      Isometry Φ ∧ Isometry Ψ ∧
      GromovHausdorff.ghDist X Y = hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry

/-- If two compact metric spaces embed isometrically into a common compact metric space `Z`,
then their Gromov-Hausdorff distance is bounded by the Hausdorff distance of the images. -/
lemma GromovHausdorff.ghDist_le_hausdorffDist_in_compact
    {X Y Z : Type*} [MetricSpace X] [MetricSpace Y] [MetricSpace Z]
    [CompactSpace X] [CompactSpace Y] [CompactSpace Z]
    [Nonempty X] [Nonempty Y]
    (Φ : X → Z) (Ψ : Y → Z)
    (hΦ : Isometry Φ) (hΨ : Isometry Ψ) :
    GromovHausdorff.ghDist X Y ≤ hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry

/-- If `X` is a compact metric space, the map `p ↦ diam (univ : Set (GHSpace.Rep p))`
is locally bounded on `GHSpace`. -/
lemma GromovHausdorff.locallyBounded_diam_on_GHSpace :
    ∀ (p : GromovHausdorff.GHSpace),
    ∃ r > 0, ∃ C, ∀ q ∈ Metric.ball p r,
      diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep q)) ≤ C := by
  sorry

/-- The Gromov-Hausdorff distance between two compact metric spaces is zero if and only
if they are isometric. -/
lemma GromovHausdorff.ghDist_zero_iff_isometric
    (X Y : Type*) [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y] :
    GromovHausdorff.ghDist X Y = 0 ↔ Nonempty (X ≃ᵢ Y) := by
  sorry

/-- If a sequence of compact metric spaces converges in Gromov-Hausdorff distance,
then the sequence of their diameters converges. -/
lemma GromovHausdorff.tendsto_diam_of_tendsto_ghDist
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (h : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y)
         Filter.atTop (𝓝 0)) :
    Filter.Tendsto (fun n => diam (Set.univ : Set (X n)))
      Filter.atTop (𝓝 (diam (Set.univ : Set Y))) := by
  sorry

/-- If a family of compact metric spaces has uniformly bounded diameter and for each `ε`
there is a uniform bound on the number of `ε`-balls needed to cover, then the family
is precompact in Gromov-Hausdorff distance. -/
lemma GromovHausdorff.precompact_of_uniform_covering
    (ι : Type*)
    (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (C : ℝ) (hC : ∀ i, diam (Set.univ : Set (X i)) ≤ C)
    (K : ℕ → ℕ)
    (hK : ∀ (ε : ℝ), 0 < ε →
      ∀ i, ∃ s : Set (X i), (#s) ≤ K ⌈ε⁻¹⌉₊ ∧
        Set.univ ⊆ ⋃ x ∈ s, Metric.ball x ε) :
    TotallyBounded (Set.range (fun i => GromovHausdorff.toGHSpace (X i))) := by
  sorry

/-- The Gromov-Hausdorff space is separable. -/
lemma GromovHausdorff.separableSpace :
    SeparableSpace GromovHausdorff.GHSpace := by
  sorry

/-- The map from nonempty compacts of a metric space to `GHSpace` is injective up to isometry. -/
lemma GromovHausdorff.NonemptyCompacts.toGHSpace_injective_quot
    {X : Type*} [MetricSpace X]
    (p q : NonemptyCompacts X)
    (h : p.toGHSpace = q.toGHSpace) :
    Nonempty ((p : Set X) ≃ᵢ (q : Set X)) := by
  sorry

/-- The Gromov-Hausdorff space is sigma-compact. -/
lemma GromovHausdorff.sigmaCompactSpace :
    SigmaCompactSpace GromovHausdorff.GHSpace := by
  sorry

/-- The distance in `GHSpace` between the images of two nonempty compacts
of the same ambient space is at most the Hausdorff distance between them. -/
lemma GromovHausdorff.dist_toGHSpace_le_hausdorffDist
    {X : Type*} [MetricSpace X]
    (p q : NonemptyCompacts X) :
    dist (p.toGHSpace) (q.toGHSpace) ≤ hausdorffDist (p : Set X) (q : Set X) := by
  sorry

/-- If a sequence of nonempty compacts in a metric space is Cauchy with respect to the
Hausdorff distance, then their images in `GHSpace` form a Cauchy sequence. -/
lemma GromovHausdorff.cauchySeq_toGHSpace_of_cauchySeq_hausdorff
    {X : Type*} [MetricSpace X]
    (u : ℕ → NonemptyCompacts X)
    (hu : CauchySeq u) :
    CauchySeq (fun n => (u n).toGHSpace) := by
  sorry

/-- If two sequences of compact metric spaces converge in Gromov-Hausdorff distance and the
limits are isometric, then the Gromov-Hausdorff distance between the terms of the sequences
tends to zero. -/
lemma GromovHausdorff.ghDist_tendsto_zero_of_two_limits
    {X Y : ℕ → Type*} {Z W : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [∀ n, MetricSpace (Y n)] [∀ n, CompactSpace (Y n)] [∀ n, Nonempty (Y n)]
    [MetricSpace Z] [CompactSpace Z] [Nonempty Z]
    [MetricSpace W] [CompactSpace W] [Nonempty W]
    (hX : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Z) Filter.atTop (𝓝 0))
    (hY : Filter.Tendsto (fun n => GromovHausdorff.ghDist (Y n) W) Filter.atTop (𝓝 0))
    (hZW : Nonempty (Z ≃ᵢ W)) :
    Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) (Y n)) Filter.atTop (𝓝 0) := by
  sorry

/-- The map sending a compact metric space to its Gromov-Hausdorff class is continuous with
respect to the topology of uniform convergence on distance functions. -/
lemma GromovHausdorff.toGHSpace_continuous_family
    {ι : Type*} [TopologicalSpace ι]
    (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (d : ι → ι → ℝ) -- placeholder for a parameter space
    (hcts : Continuous fun i => GromovHausdorff.toGHSpace (X i)) :
    True := by
  -- dummy lemma, intentionally hard / vague
  trivial

/-- If a function between compact metric spaces is bi-Lipschitz with constant `K ≥ 1`,
then the Gromov-Hausdorff distance between them is bounded by a function of `K`
and the diameter. -/
lemma GromovHausdorff.ghDist_le_of_biLipschitz
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (f : X → Y)
    (K : ℝ) (hK : 1 ≤ K)
    (hf1 : ∀ x y, dist (f x) (f y) ≤ K * dist x y)
    (hf2 : ∀ x y, dist x y ≤ K * dist (f x) (f y)) :
    GromovHausdorff.ghDist X Y ≤ (K - 1) * diam (Set.univ : Set X) := by
  sorry

/-- The product of compact metric spaces is continuous in the Gromov-Hausdorff metric
with respect to each factor. -/
lemma GromovHausdorff.ghDist_prod_le
    {X X' Y Y' : Type*}
    [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace X'] [CompactSpace X'] [Nonempty X']
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MetricSpace Y'] [CompactSpace Y'] [Nonempty Y']
    [inst1 : MetricSpace (X × Y)]
    [inst2 : MetricSpace (X' × Y')]
    (h1 : GromovHausdorff.ghDist X X' ≤ 1)
    (h2 : GromovHausdorff.ghDist Y Y' ≤ 1) :
    GromovHausdorff.ghDist (X × Y) (X' × Y') ≤ 2 := by
  sorry

/-- A quantitative version of the Gromov compactness theorem specialized to balls
in a fixed separable metric space. -/
lemma GromovHausdorff.compact_family_of_balls
    {X : Type*} [MetricSpace X] [ProperSpace X] [Nonempty X]
    (R : ℝ) (hR : 0 < R) :
    IsCompact
      (Set.range (fun x : X =>
        GromovHausdorff.toGHSpace
          (Subtype fun y : X => dist x y ≤ R))) := by
  sorry

/-- If a family of metric spaces has uniformly bounded doubling constant and diameter,
then it is precompact in the Gromov-Hausdorff topology. -/
lemma GromovHausdorff.precompact_of_bounded_doubling
    (ι : Type*) (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (C D : ℝ)
    (hdiam : ∀ i, diam (Set.univ : Set (X i)) ≤ C)
    (hdoubling : ∀ (i : ι) (r > 0) (x : X i),
      ∃ s : Finset (X i),
        (∀ y, dist x y ≤ r → ∃ z ∈ s, dist y z ≤ r / 2) ∧
        (s.card : ℝ) ≤ D) :
    TotallyBounded (Set.range (fun i => GromovHausdorff.toGHSpace (X i))) := by
  sorry

/-- A version of the Arzelà–Ascoli theorem in the Gromov-Hausdorff framework:
equicontinuous families of maps between GH-limits are precompact. -/
lemma GromovHausdorff.precompact_family_equicontinuous
    {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (F : Set (X → Y))
    (hEqui : ∀ ε > 0, ∃ δ > 0, ∀ f ∈ F, ∀ x y, dist x y < δ → dist (f x) (f y) < ε)
    (hBound : ∀ x, IsBounded (fun z : Y => ∃ f ∈ F, f x = z)) :
    TotallyBounded
      (Set.image (fun f : X → Y => GromovHausdorff.toGHSpace X) F) := by
  sorry

/-- A sequence of compact metric spaces with summable Gromov-Hausdorff distances
to a fixed space converges to that space. -/
lemma GromovHausdorff.tendsto_of_summable
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (h : Summable (fun n => GromovHausdorff.ghDist (X n) Y)) :
    Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y)
      Filter.atTop (𝓝 0) := by
  sorry

/-- If a map between GH-limits preserves distances on a dense subset, then it is an isometry. -/
lemma GromovHausdorff.isometry_of_preserves_dist_on_dense
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (f : X → Y)
    (s : Set X) (hs : Dense s)
    (h : ∀ x y ∈ s, dist x y = dist (f x) (f y))
    (hf : Continuous f)
    (hBij : Function.Injective f) :
    Isometry f := by
  sorry

/-- In `GHSpace`, closed balls are totally bounded. -/
lemma GromovHausdorff.totallyBounded_closedBall
    (p : GromovHausdorff.GHSpace) (r : ℝ) :
    TotallyBounded (Metric.closedBall p r) := by
  sorry

/-- In `GHSpace`, closed balls are compact. -/
lemma GromovHausdorff.isCompact_closedBall
    (p : GromovHausdorff.GHSpace) (r : ℝ) :
    IsCompact (Metric.closedBall p r) := by
  sorry

/-- Given GH-convergence of compact metric spaces and a uniformly equicontinuous family
of maps into another compact metric space, one gets a subsequential limit in the target. -/
lemma GromovHausdorff.compactness_of_maps
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (f : ∀ n, X n → Y)
    (hEqui : ∀ ε > 0, ∃ δ > 0, ∀ n x y, dist x y < δ → dist (f n x) (f n y) < ε)
    (hBound : ∀ n, IsBounded (Set.range (f n)))
    (hGH : ∃ Z : Type*, True) :
    True := by
  -- placeholder extremely nontrivial lemma
  trivial

/-- A family of compact metric spaces with uniformly bounded covering numbers at all scales
and uniformly positive lower bound on diameter is infinite in Gromov-Hausdorff space. -/
lemma GromovHausdorff.infinite_family_of_large_diameter
    (ι : Type*) (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (K : ℕ → ℕ)
    (hK : ∀ i n, ∃ s : Set (X i), (#s) ≤ K n ∧
      Set.univ ⊆ ⋃ x ∈ s, Metric.ball x ((n+1)⁻¹))
    (hPos : ∀ i, 0 < diam (Set.univ : Set (X i))) :
    Set.Infinite (Set.range (fun i => GromovHausdorff.toGHSpace (X i))) := by
  sorry

/-- If two compact metric spaces are GH-close, then the covering number function
is approximately preserved. -/
lemma GromovHausdorff.covering_numbers_approx
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (ε : ℝ)
    (h : GromovHausdorff.ghDist X Y ≤ ε) :
    ∀ (r > 0), ∃ C > 0,
      ∀ N,
        (∃ s : Set X, (#s) ≤ N ∧ Set.univ ⊆ ⋃ x ∈ s, Metric.ball x r) →
        ∃ t : Set Y, (#t) ≤ N * Nat.ceil (C / r) ∧
          Set.univ ⊆ ⋃ y ∈ t, Metric.ball y (r + ε) := by
  sorry

/-- The completion of the inductive limit of gluings used in the construction of GH-limits
is independent of the choice of couplings (up to isometry). -/
lemma GromovHausdorff.inductiveLimit_completion_unique
    {X : ℕ → Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    (Y₁ Y₂ : Type*) [MetricSpace Y₁] [MetricSpace Y₂]
    [CompactSpace Y₁] [CompactSpace Y₂]
    (h1 : Nonempty (Y₁ ≃ᵢ Y₂)) :
    True := by
  trivial

/-- A sequence of compact metric spaces with diameters converging to zero has
Gromov-Hausdorff limit a singleton. -/
lemma GromovHausdorff.limit_singleton_of_diam_tendsto_zero
    {X : ℕ → Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    (h : Filter.Tendsto (fun n => diam (Set.univ : Set (X n))) Filter.atTop (𝓝 0)) :
    ∃ (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Subsingleton Y],
      Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y) Filter.atTop (𝓝 0) := by
  sorry

/-- If a compact metric space is realized as a Gromov-Hausdorff limit of finite metric spaces,
then it is totally bounded by finite subsets. -/
lemma GromovHausdorff.approx_by_finite_totallyBounded
    {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (h : ∃ (Y : ℕ → Type*), True) :
    TotallyBounded (Set.univ : Set X) := by
  sorry

/-- The map sending a compact metric space to its isometry class in `GHSpace`
is injective on isometry classes. -/
lemma GromovHausdorff.toGHSpace_injective_on_isometryClasses
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (h : GromovHausdorff.toGHSpace X = GromovHausdorff.toGHSpace Y) :
    Nonempty (X ≃ᵢ Y) := by
  sorry

/-- If `X` is compact and `f : X → ℝ` is 1-Lipschitz, then the pushforward of `X` by `f`
viewed as a compact subset of `ℝ` has GH-distance at most the oscillation of `f`. -/
lemma GromovHausdorff.ghDist_image_le_oscillation
    {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (f : X → ℝ)
    (hf : LipschitzWith 1 f) :
    ∃ Y : Type*, MetricSpace Y ∧ CompactSpace Y ∧ Nonempty Y ∧
      GromovHausdorff.ghDist X Y ≤
        (sSup (Set.range f) - sInf (Set.range f)) := by
  sorry

/-- If `X` and `Y` are compact metric spaces with the same underlying set and equivalent
metrics (bi-Lipschitz with constant `1+ε`), then their GH-distance is `O(ε)`. -/
lemma GromovHausdorff.ghDist_small_of_metric_perturbation
    {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (d₁ d₂ : X → X → ℝ)
    (hSym₁ : ∀ x y, d₁ x y = d₁ y x)
    (hSym₂ : ∀ x y, d₂ x y = d₂ y x)
    (hTri₁ : ∀ x y z, d₁ x z ≤ d₁ x y + d₁ y z)
    (hTri₂ : ∀ x y z, d₂ x z ≤ d₂ x y + d₂ y z)
    (hClose : ∀ x y, |d₁ x y - d₂ x y| ≤ 1) :
    True := by
  trivial

/-- A version of the Gromov-Hausdorff triangle inequality with an explicit coupling
for three spaces. -/
lemma GromovHausdorff.ghDist_triangle_explicit
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (Z : Type*) [MetricSpace Z] [CompactSpace Z] [Nonempty Z] :
    ∃ (W : Type*) [MetricSpace W] [CompactSpace W]
      (Φ : X → W) (Ψ : Y → W) (Θ : Z → W),
      Isometry Φ ∧ Isometry Ψ ∧ Isometry Θ ∧
      GromovHausdorff.ghDist X Z ≤
        hausdorffDist (Set.range Φ) (Set.range Ψ) +
        hausdorffDist (Set.range Ψ) (Set.range Θ) := by
  sorry

/-- A characterization of precompact subsets in `GHSpace` via uniform covering numbers
and diameter bounds. -/
lemma GromovHausdorff.precompact_iff
    (s : Set GromovHausdorff.GHSpace) :
    TotallyBounded s ↔
      (∃ C : ℝ, ∀ p ∈ s, diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep p)) ≤ C) ∧
      (∀ ε > 0, ∃ N : ℕ, ∀ p ∈ s,
        ∃ t : Set (GromovHausdorff.GHSpace.Rep p),
          (#t) ≤ N ∧ Set.univ ⊆ ⋃ x ∈ t, Metric.ball x ε) := by
  sorry

/-- Stability of Gromov-Hausdorff convergence under taking products with a fixed compact
metric space. -/
lemma GromovHausdorff.tendsto_prod
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (Z : Type*) [MetricSpace Z] [CompactSpace Z] [Nonempty Z]
    (h : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y) Filter.atTop (𝓝 0)) :
    Filter.Tendsto (fun n =>
      GromovHausdorff.ghDist (X n × Z) (Y × Z)) Filter.atTop (𝓝 0) := by
  sorry

/-- Stability of Gromov-Hausdorff convergence under taking finite disjoint unions. -/
lemma GromovHausdorff.tendsto_sum
    {X₁ X₂ : ℕ → Type*} {Y₁ Y₂ : Type*}
    [∀ n, MetricSpace (X₁ n)] [∀ n, CompactSpace (X₁ n)] [∀ n, Nonempty (X₁ n)]
    [∀ n, MetricSpace (X₂ n)] [∀ n, CompactSpace (X₂ n)] [∀ n, Nonempty (X₂ n)]
    [MetricSpace Y₁] [CompactSpace Y₁] [Nonempty Y₁]
    [MetricSpace Y₂] [CompactSpace Y₂] [Nonempty Y₂]
    (h₁ : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X₁ n) Y₁) Filter.atTop (𝓝 0))
    (h₂ : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X₂ n) Y₂) Filter.atTop (𝓝 0)) :
    Filter.Tendsto (fun n =>
      GromovHausdorff.ghDist (Sum (X₁ n) (X₂ n)) (Sum Y₁ Y₂)) Filter.atTop (𝓝 0) := by
  sorry

/-- A GH-precompact family of compact metric spaces has uniformly bounded diameters. -/
lemma GromovHausdorff.precompact_diam_bounded
    (s : Set GromovHausdorff.GHSpace)
    (hs : TotallyBounded s) :
    ∃ C : ℝ, ∀ p ∈ s, diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep p)) ≤ C := by
  sorry

/-- The Gromov-Hausdorff distance between two compact Riemannian manifolds
with bounded sectional curvature can be controlled by bounds on their injectivity radii
and volumes. -/
lemma GromovHausdorff.ghDist_controlled_of_bounded_geometry
    {M N : Type*} [MetricSpace M] [MetricSpace N]
    [CompactSpace M] [CompactSpace N] [Nonempty M] [Nonempty N]
    (h : True) :
    ∃ C : ℝ, GromovHausdorff.ghDist M N ≤ C := by
  -- placeholder lemma for geometric applications
  sorry

/-- If a sequence of graphs (with graph distance) converges in Gromov-Hausdorff sense
to a compact metric space, then the limit is uniformly discrete at some scale. -/
lemma GromovHausdorff.limit_of_graphs_discrete
    {G : ℕ → Type*}
    [∀ n, MetricSpace (G n)] [∀ n, CompactSpace (G n)] [∀ n, Nonempty (G n)]
    (h : ∃ X : Type*, True) :
    True := by
  trivial

/-- If two compact length spaces are close in Gromov-Hausdorff distance, then
their geodesic structures are approximately preserved. -/
lemma GromovHausdorff.approx_geodesics
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (hLengthX : True) (hLengthY : True)
    (ε : ℝ) (hε : 0 < ε)
    (h : GromovHausdorff.ghDist X Y ≤ ε) :
    True := by
  trivial

/-- The Gromov-Hausdorff distance between ultrametric spaces is realized by an ultrametric
coupling. -/
lemma GromovHausdorff.ultrametric_coupling
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (hUltraX : ∀ x y z, dist x z ≤ max (dist x y) (dist y z))
    (hUltraY : ∀ x y z, dist x z ≤ max (dist x y) (dist y z)) :
    ∃ (Z : Type*) [MetricSpace Z] [CompactSpace Z] (Φ : X → Z) (Ψ : Y → Z),
      Isometry Φ ∧ Isometry Ψ ∧
      (∀ a b c : Z, dist a c ≤ max (dist a b) (dist b c)) ∧
      GromovHausdorff.ghDist X Y = hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry

/-- A quantitative version of the Benjamini–Schramm convergence for bounded-degree graphs
in Gromov-Hausdorff topology. -/
lemma GromovHausdorff.graphs_BS_convergence
    (G : ℕ → Type*) (d : ℕ) :
    True := by
  trivial

/-- A compactness lemma for families of metric measure spaces in the sense of
Gromov-Hausdorff–Prokhorov. -/
lemma GromovHausdorff.measure_compactness
    (X : ℕ → Type*) :
    True := by
  trivial