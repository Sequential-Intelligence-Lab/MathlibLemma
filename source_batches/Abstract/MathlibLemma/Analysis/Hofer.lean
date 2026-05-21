import Mathlib

/-- If a sequence in a metric space is Cauchy and all its points lie in a closed ball,
then its limit also lies in that closed ball. -/
lemma CauchySeq.mem_closedBall_of_tendsto {X : Type*} [MetricSpace X]
    {u : ℕ → X} {x y : X} {r : ℝ}
    (hc : CauchySeq u) (hu : ∀ n, dist (u n) x ≤ r)
    (hlim : Tendsto u atTop (𝓝 y)) :
    dist y x ≤ r := by
  sorry

/-- If a sequence is Cauchy and has a convergent subsequence, then the sequence converges
to the same limit. -/
lemma CauchySeq.tendsto_of_subseq_tendsto {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u)
    {φ : ℕ → ℕ} (hφ : StrictMono φ)
    {x : X} (hsub : Tendsto (u ∘ φ) atTop (𝓝 x)) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a function is Lipschitz with constant `K` and a sequence is Cauchy,
then its image is Cauchy. -/
lemma CauchySeq.comp_lipschitz {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {u : ℕ → X} {f : X → Y} {K : ℝ}
    (hc : CauchySeq u) (hf : LipschitzWith K f) :
    CauchySeq (fun n => f (u n)) := by
  sorry

/-- If a continuous function on a complete metric space sends every Cauchy sequence
to a Cauchy sequence, it is uniformly continuous on bounded sets. -/
lemma Continuous.uniformContinuousOn_bounded_of_cauchy_image
    {X Y : Type*} [MetricSpace X] [CompleteSpace X] [MetricSpace Y]
    {f : X → Y} (hf : Continuous f)
    (hC : ∀ u : ℕ → X, CauchySeq u → CauchySeq (fun n => f (u n))) :
    ∀ R > 0, UniformContinuousOn f {x | dist x 0 ≤ R} := by
  sorry

/-- If a sequence in a metric space has summable successive distances,
then it is a Cauchy sequence. -/
lemma CauchySeq_of_summable_dist_succ {X : Type*} [MetricSpace X]
    (u : ℕ → X)
    (h : Summable (fun n => dist (u n) (u (n+1)))) :
    CauchySeq u := by
  sorry

/-- If all tails of a sequence in a metric space are contained in a closed ball,
then the limit (if it exists) is in that ball. -/
lemma tendsto.mem_closedBall_of_eventually {X : Type*} [MetricSpace X]
    {u : ℕ → X} {x y : X} {r : ℝ}
    (hlim : Tendsto u atTop (𝓝 y))
    (hball : ∀ᶠ n in atTop, dist (u n) x ≤ r) :
    dist y x ≤ r := by
  sorry

/-- A sequence in a metric space is Cauchy if the distance between any two far enough terms
is bounded by a geometric sequence. -/
lemma CauchySeq_of_le_geometric' {X : Type*} [MetricSpace X]
    (u : ℕ → X) (ε : ℝ) (q : ℝ)
    (hq : 0 < q) (hq1 : q < 1)
    (h : ∀ m n, m ≤ n → dist (u m) (u n) ≤ ε * q^m) :
    CauchySeq u := by
  sorry

/-- If two sequences in a metric space converge, then the distance between the terms
converges to the distance between the limits. -/
lemma tendsto_dist_of_tendsto {X : Type*} [MetricSpace X]
    {u v : ℕ → X} {x y : X}
    (hu : Tendsto u atTop (𝓝 x)) (hv : Tendsto v atTop (𝓝 y)) :
    Tendsto (fun n => dist (u n) (v n)) atTop (𝓝 (dist x y)) := by
  sorry

/-- A function on a compact metric space which sends Cauchy sequences to Cauchy sequences
is uniformly continuous. -/
lemma uniformContinuous_of_cauchySeq {X Y : Type*} [MetricSpace X] [CompactSpace X]
    [MetricSpace Y] {f : X → Y}
    (hC : ∀ u : ℕ → X, CauchySeq u → CauchySeq (fun n => f (u n))) :
    UniformContinuous f := by
  sorry

/-- If a function on a metric space has the property that it is locally Lipschitz at every
point with a uniform local Lipschitz constant on a compact set, then it is globally Lipschitz
on that compact set. -/
lemma LipschitzOn_of_locally_LipschitzOn_compact
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} {K : ℝ} {s : Set X} (hs : IsCompact s)
    (hloc : ∀ x ∈ s, ∃ r > 0, ∀ {y z}, y ∈ s → z ∈ s → dist y x < r → dist z x < r →
        dist (f y) (f z) ≤ K * dist y z) :
    LipschitzOnWith K f s := by
  sorry

/-- If a function between metric spaces is Lipschitz with constant `K ≤ 1`, then it is
nonexpansive. -/
lemma LipschitzWith.nonexpansive {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} {K : ℝ} (hK : K ≤ 1) (hf : LipschitzWith K f) :
    ∀ x y, dist (f x) (f y) ≤ dist x y := by
  sorry

/-- If `f` is uniformly continuous and sends Cauchy sequences to convergent sequences,
then the codomain is complete on the image closure. -/
lemma completeSpace_closure_image_of_uniformContinuous
    {X Y : Type*} [MetricSpace X] [CompleteSpace X] [MetricSpace Y]
    {f : X → Y} (hf : UniformContinuous f) :
    CompleteSpace (closure (range f)) := by
  sorry

/-- In a normed group, a series whose partial sums form a Cauchy sequence is summable. -/
lemma Summable_of_cauchySeq_partial_sums {G : Type*} [NormedGroup G]
    (a : ℕ → G) (h : CauchySeq fun n => ∑ i in Finset.range n, a i) :
    Summable a := by
  sorry

/-- A sequence of reals with summable absolute differences is Cauchy. -/
lemma CauchySeq_of_summable_abs_sub (u : ℕ → ℝ)
    (h : Summable (fun n => |u (n+1) - u n|)) :
    CauchySeq u := by
  sorry

/-- If a sequence of reals is monotone and bounded, then it is Cauchy. -/
lemma CauchySeq_of_monotone_bounded {u : ℕ → ℝ}
    (hmono : Monotone u) (hb : ∃ M, ∀ n, |u n| ≤ M) :
    CauchySeq u := by
  sorry

/-- If a sequence of reals is antitone and bounded, then it is Cauchy. -/
lemma CauchySeq_of_antitone_bounded {u : ℕ → ℝ}
    (hmono : Antitone u) (hb : ∃ M, ∀ n, |u n| ≤ M) :
    CauchySeq u := by
  sorry

/-- If two real sequences are eventually within an `ℓ¹`-summable error, then they converge
or diverge together. -/
lemma tendsto_iff_tendsto_of_summable_diff {u v : ℕ → ℝ}
    (h : Summable (fun n => |u n - v n|)) :
    (∃ x, Tendsto u atTop (𝓝 x)) ↔ ∃ y, Tendsto v atTop (𝓝 y) := by
  sorry

/-- A continuous function on `ℝ` that sends Cauchy sequences to Cauchy sequences is uniformly
continuous on any closed interval. -/
lemma Continuous.uniformContinuousOn_Icc_of_cauchySeq
    {f : ℝ → ℝ} (hf : Continuous f)
    (hC : ∀ u : ℕ → ℝ, CauchySeq u → CauchySeq fun n => f (u n)) :
    ∀ a b : ℝ, a ≤ b → UniformContinuousOn f (Set.Icc a b) := by
  sorry

/-- A bounded below subadditive sequence of reals, normalized, has a limit inferior. -/
lemma liminf_norm_subadditive_exists {u : ℕ → ℝ}
    (hsub : ∀ m n, u (m + n) ≤ u m + u n)
    (hbound : ∃ C, ∀ n, u n ≥ C) :
    ∃ L, Filter.liminf atTop (fun n => u n / (n+1)) ≠ ⊥ := by
  sorry

/-- If a real sequence has bounded differences and converges, then it is Cauchy. -/
lemma CauchySeq_of_tendsto_of_bdd_diff {u : ℕ → ℝ} {x : ℝ}
    (hlim : Tendsto u atTop (𝓝 x))
    (hbd : ∃ C, ∀ n, |u (n+1) - u n| ≤ C) :
    CauchySeq u := by
  sorry

/-- If a real sequence is eventually nondecreasing and bounded above, then it has a limit. -/
lemma exists_tendsto_of_eventually_mono_bdd {u : ℕ → ℝ}
    (hmono : ∀ᶠ n in atTop, u n ≤ u (n+1))
    (hb : ∃ M, ∀ n, u n ≤ M) :
    ∃ x, Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a real sequence is eventually nonincreasing and bounded below, then it has a limit. -/
lemma exists_tendsto_of_eventually_antitone_bdd {u : ℕ → ℝ}
    (hmono : ∀ᶠ n in atTop, u (n+1) ≤ u n)
    (hb : ∃ m, ∀ n, m ≤ u n) :
    ∃ x, Tendsto u atTop (𝓝 x) := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and bounded on every compact set, then it is locally bounded. -/
lemma Continuous.locally_bounded_of_bounded_on_compacts
    {f : ℝ → ℝ} (hf : Continuous f)
    (hK : ∀ K : Set ℝ, IsCompact K → ∃ M, ∀ x ∈ K, |f x| ≤ M) :
    ∀ x, ∃ r > 0, ∃ M, ∀ y, |y - x| ≤ r → |f y| ≤ M := by
  sorry

/-- If a real function is continuous and has a finite limit at infinity, then the limit at
infinity equals the limit of the function along any sequence tending to infinity. -/
lemma Tendsto.comp_tendsto_atTop_real
    {f : ℝ → ℝ} {u : ℕ → ℝ} {L : ℝ}
    (hf : Tendsto f atTop (𝓝 L)) (hu : Tendsto u atTop atTop) :
    Tendsto (fun n => f (u n)) atTop (𝓝 L) := by
  sorry

/-- If a real function is continuous and `f x ≥ 0` for large `x`, and its limit at infinity
is negative, we get a contradiction. -/
lemma not_tendsto_atTop_of_eventually_nonneg_of_limit_neg
    {f : ℝ → ℝ} {L : ℝ}
    (hf : Tendsto f atTop (𝓝 L)) (hL : L < 0)
    (hnonneg : ∀ᶠ x in atTop, 0 ≤ f x) :
    False := by
  sorry

/-- If a function `u : ℕ → ℝ` tends to `+∞`, then there exists a monotone subsequence that also
tends to `+∞`. -/
lemma exists_subseq_mono_tendsto_atTop {u : ℕ → ℝ}
    (hu : Tendsto u atTop atTop) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (Monotone fun n => u (φ n)) ∧ Tendsto (fun n => u (φ n)) atTop atTop := by
  sorry

/-- If the norm of a sequence in a normed group is summable, then the sequence converges to 0. -/
lemma tendsto_zero_of_summable_norm {G : Type*} [NormedGroup G]
    (u : ℕ → G) (h : Summable (fun n => ‖u n‖)) :
    Tendsto u atTop (𝓝 0) := by
  sorry

/-- A function of two variables which is Lipschitz in each variable separately with constants
`K₁` and `K₂` is jointly Lipschitz with constant `K₁ + K₂`. -/
lemma LipschitzWith_sum_of_LipschitzIn_each
    {X Y Z : Type*} [MetricSpace X] [MetricSpace Y] [MetricSpace Z]
    {f : X → Y → Z} {K₁ K₂ : ℝ}
    (h1 : ∀ y, LipschitzWith K₁ (fun x => f x y))
    (h2 : ∀ x, LipschitzWith K₂ (fun y => f x y)) :
    LipschitzWith (K₁ + K₂) (fun p : X × Y => f p.1 p.2) := by
  sorry

/-- A nonnegative real sequence with divergent sum must have a subsequence tending to `0`. -/
lemma exists_subseq_tendsto_zero_of_sum_infinite {u : ℕ → ℝ}
    (hpos : ∀ n, 0 ≤ u n) (hdiv : ¬ Summable u) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun n => u (φ n)) atTop (𝓝 0) := by
  sorry

/-- If a nonnegative real sequence has convergent sum, then for any `ε > 0`, only finitely many
terms exceed `ε`. -/
lemma finite_setOf_gt_of_summable {u : ℕ → ℝ} (hpos : ∀ n, 0 ≤ u n)
    (hs : Summable u) (ε : ℝ) (hε : 0 < ε) :
    {n | ε < u n}.Finite := by
  sorry

/-- In a metric space, if every Cauchy sequence converges, then the space is complete. -/
lemma complete_of_cauchySeq_tendsto {X : Type*} [MetricSpace X]
    (h : ∀ u : ℕ → X, CauchySeq u → ∃ x, Tendsto u atTop (𝓝 x)) :
    CompleteSpace X := by
  sorry

/-- A uniformly continuous function between metric spaces is sequentially uniformly continuous:
for any `ε > 0`, there exists `N` such that if `n ≥ N` and `m ≥ N`, then the images of `u n`
and `u m` are within `ε`, for any sequence `u`. -/
lemma UniformContinuous.sequential_uniform {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} (hf : UniformContinuous f) :
    ∀ ε > 0, ∃ δ > 0, ∀ u : ℕ → X, ∀ m n,
      dist (u m) (u n) < δ → dist (f (u m)) (f (u n)) < ε := by
  sorry

/-- A continuous function on a compact metric space is uniformly continuous, via sequences. -/
lemma Continuous.uniformContinuous_of_compact_seq
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [MetricSpace Y]
    {f : X → Y} (hf : Continuous f) :
    UniformContinuous f := by
  sorry

/-- A sequence of sets in a metric space with decreasing closed balls and radius tending to 0
has an intersection which contains at most one point. -/
lemma card_intersection_closedBalls_le_one
    {X : Type*} [MetricSpace X] [ProperSpace X]
    (x : ℕ → X) (r : ℕ → ℝ)
    (hmono : ∀ n, r (n+1) ≤ r n)
    (hr0 : Tendsto r atTop (𝓝 0)) :
    (Set.sInter (Set.range fun n => Metric.closedBall (x n) (r n))).Subsingleton := by
  sorry

/-- In a complete metric space, nested nonempty closed sets with diameters tending to zero
have a nonempty intersection. -/
lemma exists_mem_sInter_of_nested_closed_sets
    {X : Type*} [MetricSpace X] [CompleteSpace X]
    (F : ℕ → Set X)
    (hclosed : ∀ n, IsClosed (F n))
    (hnonempty : ∀ n, (F n).Nonempty)
    (hmono : ∀ n, F (n+1) ⊆ F n)
    (hdiam : Tendsto (fun n => Metric.diam (F n)) atTop (𝓝 0)) :
    (Set.sInter (Set.range F)).Nonempty := by
  sorry

/-- In a complete metric space, every bounded decreasing sequence of nonempty closed sets
with diameters tending to zero has a unique point in the intersection. -/
lemma exists_unique_of_nested_closed_sets
    {X : Type*} [MetricSpace X] [CompleteSpace X]
    (F : ℕ → Set X)
    (hclosed : ∀ n, IsClosed (F n))
    (hnonempty : ∀ n, (F n).Nonempty)
    (hmono : ∀ n, F (n+1) ⊆ F n)
    (hbounded : ∃ x R, ∀ n y ∈ F n, dist y x ≤ R)
    (hdiam : Tendsto (fun n => Metric.diam (F n)) atTop (𝓝 0)) :
    ∃! x, x ∈ Set.sInter (Set.range F) := by
  sorry

/-- A nonnegative submartingale (in a purely measure-free sense of conditional expectation
inequality) has nondecreasing expectations. (Schematic statement without measures.) -/
lemma expectation_mono_of_submartingale
    (X : ℕ → ℝ) (E : ℕ → ℝ → ℝ)
    (hsub : ∀ n x, E n (X (n+1)) ≥ X n)
    (hlin : ∀ n, IsLinearMap ℝ (E n)) :
    ∀ n, E n (X n) ≤ E (n+1) (X (n+1)) := by
  sorry

/-- If a function between metric spaces is locally Lipschitz with a uniform local bound
on a connected set, then it is globally Lipschitz on that set. -/
lemma LipschitzOn_of_locally_LipschitzOn_connected
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} {s : Set X} (hs : IsConnected s)
    (h : ∀ x ∈ s, ∃ r > 0, ∀ y z ∈ s, dist y x < r → dist z x < r →
        dist (f y) (f z) ≤ dist y z) :
    LipschitzOnWith 1 f s := by
  sorry

/-- If a continuous function on a compact metric space is injective, then its inverse is
continuous. -/
lemma continuous_inverse_of_compact_injective
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [MetricSpace Y]
    {f : X → Y} (hf : Continuous f)
    (hinj : Function.Injective f) :
    Continuous (fun y : range f => (hinj.invFun y.property)) := by
  sorry

/-- A real sequence with eventually strictly increasing terms and bounded above has a limit. -/
lemma exists_tendsto_of_eventually_strictMono_bdd {u : ℕ → ℝ}
    (hmono : ∀ᶠ n in atTop, u n < u (n+1))
    (hb : ∃ M, ∀ n, u n ≤ M) :
    ∃ x, Tendsto u atTop (𝓝 x) := by
  sorry

/-- If the distance from `u n` to a point `x` tends to zero, then `u` converges to `x`. -/
lemma tendsto_of_dist_tendsto_zero {X : Type*} [MetricSpace X]
    {u : ℕ → X} {x : X}
    (h : Tendsto (fun n => dist (u n) x) atTop (𝓝 0)) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a sequence in a metric space has a unique cluster point, then it converges. -/
lemma tendsto_of_uniqueClusterPt {X : Type*} [MetricSpace X]
    {u : ℕ → X} {x : X}
    (h : {y | y ∈ closure (Set.range u)} = {x}) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a real function is Lipschitz on a compact interval, then it is uniformly continuous
on that interval. -/
lemma LipschitzOn.uniformContinuousOn_Icc
    {f : ℝ → ℝ} {K a b : ℝ} (hK : LipschitzOnWith K f (Set.Icc a b)) :
    UniformContinuousOn f (Set.Icc a b) := by
  sorry

/-- A monotone function on `ℝ` has left and right limits at every point. -/
lemma exists_left_right_limits_of_monotone
    {f : ℝ → ℝ} (hmono : Monotone f) (x : ℝ) :
    ∃ l r, Filter.Tendsto f (𝓝[<] x) (𝓝 l) ∧ Filter.Tendsto f (𝓝[>] x) (𝓝 r) := by
  sorry

/-- A monotone function on `ℝ` has at most countably many discontinuities. -/
lemma countable_discontinuities_of_monotone
    {f : ℝ → ℝ} (hmono : Monotone f) :
    (Set {x | ¬ ContinuousAt f x}).Countable := by
  sorry

/-- If a sequence in a metric space is eventually constant, then it converges. -/
lemma tendsto_of_eventually_const {X : Type*} [MetricSpace X]
    {u : ℕ → X} {x : X} (h : ∀ᶠ n in atTop, u n = x) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a series of nonnegative reals diverges, then the sequence of partial sums
tends to `+∞`. -/
lemma tendsto_atTop_of_not_summable {u : ℕ → ℝ}
    (hpos : ∀ n, 0 ≤ u n) (hdiv : ¬ Summable u) :
    Tendsto (fun n => ∑ k in Finset.range n, u k) atTop atTop := by
  sorry

/-- A real sequence whose partial sums form a Cauchy sequence is summable. -/
lemma Summable_of_cauchySeq_partial_sums' (u : ℕ → ℝ)
    (h : CauchySeq fun n => ∑ k in Finset.range n, u k) :
    Summable u := by
  sorry

/-- In a normed group, the difference of partial sums of a summable series tends to zero. -/
lemma tendsto_partial_sum_diff_of_summable {G : Type*} [NormedGroup G]
    (a : ℕ → G) (h : Summable a) :
    Tendsto (fun n => ∑ k in Finset.range (n+1), a k - ∑ k in Finset.range n, a k) atTop (𝓝 0) := by
  sorry

/-- A Cauchy sequence in a compact metric space converges. -/
lemma CauchySeq.tendsto_of_compact {X : Type*} [MetricSpace X] [CompactSpace X]
    {u : ℕ → X} (h : CauchySeq u) :
    ∃ x, Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a sequence in a metric space has a convergent subsequence and is Cauchy, then the
whole sequence converges to the same limit as that subsequence. -/
lemma CauchySeq.tendsto_of_subseq {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u)
    {φ : ℕ → ℕ} (hφ : StrictMono φ) {x : X}
    (hφlim : Tendsto (fun n => u (φ n)) atTop (𝓝 x)) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If `f` is uniformly continuous and `u` is Cauchy, then `f ∘ u` is Cauchy. -/
lemma CauchySeq.comp_uniformContinuous
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} (hf : UniformContinuous f)
    {u : ℕ → X} (hu : CauchySeq u) :
    CauchySeq (fun n => f (u n)) := by
  sorry

/-- If `f : X → ℝ` is continuous and bounded below, then the infimum over a compact set
is attained. -/
lemma isClosed_setOf_min_on_compact
    {X : Type*} [TopologicalSpace X]
    [T1Space X] {f : X → ℝ} (hf : Continuous f)
    {K : Set X} (hK : IsCompact K) :
    ∃ x ∈ K, ∀ y ∈ K, f x ≤ f y := by
  sorry

/-- If a continuous function on `ℝ` has finite limits at both `+∞` and `-∞`,
then it is bounded. -/
lemma bounded_of_tendsto_atTop_atBot {f : ℝ → ℝ} {L₁ L₂ : ℝ}
    (h1 : Tendsto f atTop (𝓝 L₁))
    (h2 : Tendsto f atBot (𝓝 L₂)) :
    ∃ M, ∀ x, |f x| ≤ M := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and strictly monotone, then its inverse on the image
is continuous. -/
lemma continuous_invOn_of_strictMono
    {f : ℝ → ℝ} (hcont : Continuous f) (hmono : StrictMono f) :
    Continuous (fun y : Set.range f => (hmono.injective.invFun y.property)) := by
  sorry

/-- A sequence of reals whose absolute value is eventually decreasing and tends to 0 is
summable if the alternating series test applies. -/
lemma Summable_of_alternating_monotone_tendsto_zero
    (u : ℕ → ℝ)
    (hdecr : ∀ᶠ n in atTop, |u (n+1)| ≤ |u n|)
    (h0 : Tendsto u atTop (𝓝 0)) :
    Summable (fun n => (-1 : ℝ)^n * u n) := by
  sorry

/-- If `f : ℝ → ℝ` is continuous, nonnegative, and integrable on every bounded interval,
then the improper integral from `0` to `+∞` exists as a limit of integrals. (Schematic.) -/
lemma exists_lim_integral_atTop_of_nonneg
    (f : ℝ → ℝ)
    (hf_cont : Continuous f)
    (hf_nonneg : ∀ x, 0 ≤ f x)
    (hf_int : ∀ a b, a ≤ b → IntegrableOn f (Set.Icc a b)) :
    ∃ L, Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, f x) atTop (𝓝 L) := by
  sorry

/-- If a sequence of nonnegative reals is summable and dominates another nonnegative sequence,
then the second sequence is summable. -/
lemma Summable_of_le_of_nonneg
    {u v : ℕ → ℝ} (hu : Summable u)
    (hpos : ∀ n, 0 ≤ v n) (hle : ∀ n, v n ≤ u n) :
    Summable v := by
  sorry

/-- A continuous function from a compact metric space to `ℝ` is bounded and attains its bounds. -/
lemma Continuous.exists_max_min_on_compact
    {X : Type*} [MetricSpace X] [CompactSpace X]
    {f : X → ℝ} (hf : Continuous f) :
    ∃ x y, (∀ z, f z ≤ f x) ∧ (∀ z, f y ≤ f z) := by
  sorry

/-- If a sequence in a metric space has all of its cluster points contained in a closed set `s`,
and the sequence converges, then the limit lies in `s`. -/
lemma mem_of_tendsto_of_clusterPts_subset
    {X : Type*} [MetricSpace X]
    {u : ℕ → X} {x : X} {s : Set X}
    (hlim : Tendsto u atTop (𝓝 x))
    (hclosed : IsClosed s)
    (hcl : {y | y ∈ closure (Set.range u)} ⊆ s) :
    x ∈ s := by
  sorry

/-- If a sequence of sets in a metric space is nested and the diameters go to 0,
then any two points in the intersection are equal. -/
lemma sInter_eq_singleton_of_diam_eq_zero
    {X : Type*} [MetricSpace X]
    (F : ℕ → Set X)
    (hmono : ∀ n, F (n+1) ⊆ F n)
    (hdiam : Tendsto (fun n => Metric.diam (F n)) atTop (𝓝 0)) :
    (Set.sInter (Set.range F)).Subsingleton := by
  sorry

/-- If a sequence in a metric space is Cauchy and has a unique cluster point, it converges
to that point. -/
lemma CauchySeq.tendsto_of_uniqueClusterPt
    {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u) {x : X}
    (huniq : {y | y ∈ closure (Set.range u)} = {x}) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- A real sequence with summable differences from a convergent sequence is convergent. -/
lemma tendsto_of_summable_diff_tendsto {u v : ℕ → ℝ} {x : ℝ}
    (hv : Tendsto v atTop (𝓝 x))
    (h : Summable (fun n => |u n - v n|)) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If `f : ℝ → ℝ` is locally Lipschitz and globally bounded on `ℝ`, then it is globally
Lipschitz. -/
lemma Lipschitz_of_locally_Lipschitz_bounded
    {f : ℝ → ℝ}
    (hloc : ∀ x, ∃ r K, 0 < r ∧ 0 ≤ K ∧ ∀ {y z}, |y - x| < r → |z - x| < r →
        |f y - f z| ≤ K * |y - z|)
    (hbd : ∃ M, ∀ x, |f x| ≤ M) :
    ∃ K, LipschitzWith K f := by
  sorry

/-- A monotone and bounded function from `ℝ` to `ℝ` has a limit at infinity. -/
lemma exists_limit_atTop_of_monotone_bdd
    {f : ℝ → ℝ} (hmono : Monotone f)
    (hb : ∃ M, ∀ x, f x ≤ M) :
    ∃ L, Tendsto f atTop (𝓝 L) := by
  sorry

/-- A monotone and bounded below function from `ℝ` to `ℝ` has a limit at `-∞`. -/
lemma exists_limit_atBot_of_monotone_bddBelow
    {f : ℝ → ℝ} (hmono : Monotone f)
    (hb : ∃ m, ∀ x, m ≤ f x) :
    ∃ L, Tendsto f atBot (𝓝 L) := by
  sorry

/-- If the derivative of a real function is bounded by `K`, then the function is globally
Lipschitz with constant `K` (mean value theorem style). -/
lemma Lipschitz_of_deriv_bounded
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (hderiv : ∀ x, ‖deriv f x‖ ≤ 1) :
    LipschitzWith 1 f := by
  sorry

/-- If a real sequence is Cauchy and all its values lie in a closed interval, then the limit
exists and lies in that interval. -/
lemma CauchySeq.exists_tendsto_and_mem_Icc
    (u : ℕ → ℝ) (a b : ℝ) (hab : a ≤ b)
    (hc : CauchySeq u) (hu : ∀ n, u n ∈ Set.Icc a b) :
    ∃ x ∈ Set.Icc a b, Tendsto u atTop (𝓝 x) := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and tends to `0` at infinity, then for any `ε > 0`,
`|f x| ≤ ε` for sufficiently large `x`. -/
lemma eventually_abs_le_of_tendsto_zero_atTop
    {f : ℝ → ℝ}
    (hf : Tendsto f atTop (𝓝 0)) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ x in atTop, |f x| ≤ ε := by
  sorry

/-- A bounded increasing sequence of reals has a limit and the limit is the supremum
of the range. -/
lemma tendsto_of_monotone_bdd_above_sup
    {u : ℕ → ℝ} (hmono : Monotone u)
    (hb : ∃ M, ∀ n, u n ≤ M) :
    ∃ L, Tendsto u atTop (𝓝 L)
      ∧ L = sSup (Set.range u) := by
  sorry

/-- A bounded decreasing sequence of reals has a limit and the limit is the infimum
of the range. -/
lemma tendsto_of_antitone_bdd_below_inf
    {u : ℕ → ℝ} (hmono : Antitone u)
    (hb : ∃ m, ∀ n, m ≤ u n) :
    ∃ L, Tendsto u atTop (𝓝 L)
      ∧ L = sInf (Set.range u) := by
  sorry

/-- If `f : ℝ → ℝ` is convex and differentiable, then its derivative is monotone. -/
lemma monotone_deriv_of_convex
    {f : ℝ → ℝ}
    (hconv : Convex ℝ (Set.univ : Set ℝ))
    (hf : Differentiable ℝ f) :
    Monotone (deriv f) := by
  sorry

/-- If a sequence in a metric space is Cauchy and has a subsequence converging to `x`,
then the whole sequence converges to `x`. -/
lemma CauchySeq.tendsto_of_hasSubseq_tendsto
    {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u)
    {φ : ℕ → ℕ} (hφ : StrictMono φ) {x : X}
    (hlim : Tendsto (fun n => u (φ n)) atTop (𝓝 x)) :
    Tendsto u atTop (𝓝 x) := by
  sorry

/-- If a sequence is Cauchy with respect to the extended nonnegative reals `ENNReal`,
given by an `EMetricSpace`, it is Cauchy in the induced metric space when all distances
are finite. -/
lemma CauchySeq_of_EMetric_CauchySeq
    {X : Type*} [EMetricSpace X]
    (hfin : ∀ x y : X, edist x y < ⊤)
    {u : ℕ → X} (hc : CauchySeq u) :
    @CauchySeq X (EMetricSpace.toMetricSpace) u := by
  sorry

/-- If a sequence in `ℝ` is such that `u (n+1) ≥ u n + c` for some `c > 0`, then
`u n` tends to `+∞`. -/
lemma tendsto_atTop_of_add_const_le {u : ℕ → ℝ} {c : ℝ}
    (hc : 0 < c) (hstep : ∀ n, u (n+1) ≥ u n + c) :
    Tendsto u atTop atTop := by
  sorry

/-- If a function from a compact metric space to `ℝ` is uniformly continuous and
Lipschitz with small constant, then it is a contraction and has a unique fixed point. -/
lemma exists_unique_fixedPoint_of_contraction
    {X : Type*} [MetricSpace X] [CompactSpace X]
    (f : X → X) {K : ℝ} (hK0 : 0 ≤ K) (hK1 : K < 1)
    (hf : LipschitzWith K f) :
    ∃! x, f x = x := by
  sorry

/-- If a function from `ℝ` to `ℝ` is locally uniformly continuous and globally bounded
on compact sets, then it is globally uniformly continuous. -/
lemma UniformContinuous_of_locally_uniformContinuous_bounded
    {f : ℝ → ℝ}
    (hloc : ∀ x, ∃ r > 0, UniformContinuousOn f (Metric.ball x r))
    (hK : ∀ K : Set ℝ, IsCompact K → ∃ L, ∀ x ∈ K, ∀ y ∈ K, |f x - f y| ≤ L * |x - y|) :
    UniformContinuous f := by
  sorry

/-- If a real sequence is nonnegative and its sums over dyadic blocks are bounded, then
the whole series is summable. -/
lemma Summable_of_dyadic_block_bound
    (u : ℕ → ℝ) (hpos : ∀ n, 0 ≤ u n)
    (hblock : ∃ C, ∀ k, ∑ n in Finset.Icc (2^k) (2^(k+1)-1), u n ≤ C) :
    Summable u := by
  sorry

/-- If `f : ℝ → ℝ` is differentiable everywhere and `deriv f` is integrable on every bounded
interval, then `f` is absolutely continuous on compact intervals. -/
lemma absolutelyContinuous_on_Icc_of_deriv_integrable
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (hint : ∀ a b, a ≤ b → IntervalIntegrable (deriv f) volume a b) :
    ∀ a b, a ≤ b → MeasureTheory.AEStronglyMeasurable
      (fun x => deriv f x) volume
      ∧ (∀ ε > 0, ∃ δ > 0, ∀ {n} (p : Fin n → ℝ × ℝ),
            (∀ i, (p i).1 < (p i).2) →
            (∀ i, (p i).1 ≥ a ∧ (p i).2 ≤ b) →
            (∑ i, ((p i).2 - (p i).1)) < δ →
            (∑ i, |f (p i).2 - f (p i).1|) < ε) := by
  sorry

/-- If a sequence of reals tends to a limit and is eventually nonnegative, then so does
its absolute value. -/
lemma tendsto_abs_of_tendsto_nonneg
    {u : ℕ → ℝ} {L : ℝ}
    (hu : Tendsto u atTop (𝓝 L))
    (hpos : ∀ᶠ n in atTop, 0 ≤ u n) :
    Tendsto (fun n => |u n|) atTop (𝓝 |L|) := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and `f x ≥ c` for large `x`, and `f` tends to a limit `L`,
then `L ≥ c`. -/
lemma le_of_tendsto_of_eventually_ge
    {f : ℝ → ℝ} {L c : ℝ}
    (hf : Tendsto f atTop (𝓝 L))
    (hge : ∀ᶠ x in atTop, c ≤ f x) :
    c ≤ L := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and `f x ≤ c` for large `x`, and `f` tends to a limit `L`,
then `L ≤ c`. -/
lemma ge_of_tendsto_of_eventually_le
    {f : ℝ → ℝ} {L c : ℝ}
    (hf : Tendsto f atTop (𝓝 L))
    (hle : ∀ᶠ x in atTop, f x ≤ c) :
    L ≤ c := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and integrable on any bounded interval, and tends to 0 at
infinity, then the improper integral from `0` to `∞` of `f'` equals `-f 0`. (Schematic.) -/
lemma integral_deriv_atTop_of_tendsto_zero
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (h0 : IntegrableOn (deriv f) (Set.Icc 0 1))
    (hdec : ∀ a b, a ≤ b → IntegrableOn (deriv f) (Set.Icc a b))
    (hlim : Tendsto f atTop (𝓝 0)) :
    Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, deriv f x) atTop (𝓝 (-f 0)) := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and has finite limits at `±∞`, then `f` is uniformly
continuous. -/
lemma UniformContinuous_of_tendsto_atTop_atBot
    {f : ℝ → ℝ} {L₁ L₂ : ℝ}
    (h1 : Tendsto f atTop (𝓝 L₁))
    (h2 : Tendsto f atBot (𝓝 L₂)) :
    UniformContinuous f := by
  sorry

/-- If a sequence of reals is such that the sequence of partial sums is Cauchy, then the
series is summable. -/
lemma Summable_of_cauchySeq_partial_sum_real
    (u : ℕ → ℝ) (hc : CauchySeq fun n => ∑ k in Finset.range n, u k) :
    Summable u := by
  sorry

/-- If `f : ℝ → ℝ` is differentiable and its derivative is bounded, then `f` is Lipschitz. -/
lemma Lipschitz_of_deriv_bounded'
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (hderiv : ∀ x, |deriv f x| ≤ 1) :
    LipschitzWith 1 f := by
  sorry

/-- If a function on `ℝ` is uniformly continuous and its values on ℤ are summable, then
the sum over ℤ is absolutely convergent. (Schematic.) -/
lemma absSummable_int_of_uniformContinuous
    {f : ℝ → ℝ}
    (hf : UniformContinuous f)
    (hs : Summable fun n : ℤ => f n) :
    Summable fun n : ℤ => |f n| := by
  sorry

/-- If a function on a compact metric space is uniformly continuous, then for any sequence
with vanishing distances, the images also have vanishing distances. -/
lemma UniformContinuous.tendsto_dist_zero_of_tendsto_dist_zero
    {X Y : Type*} [MetricSpace X] [MetricSpace Y] [CompactSpace X]
    {f : X → Y} (hf : UniformContinuous f)
    {u v : ℕ → X}
    (h : Tendsto (fun n => dist (u n) (v n)) atTop (𝓝 0)) :
    Tendsto (fun n => dist (f (u n)) (f (v n))) atTop (𝓝 0) := by
  sorry

/-- If `f : ℝ → ℝ` is continuous and integrable on every compact interval and
`∫_0^R f` has a limit as `R → ∞`, then the improper integral from 0 to ∞ exists. -/
lemma exists_improper_integral_atTop_of_tendsto_integral
    {f : ℝ → ℝ}
    (hf : ∀ a b, a ≤ b → IntegrableOn f (Set.Icc a b))
    (hlim : ∃ L, Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, f x) atTop (𝓝 L)) :
    ∃ L, Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, f x) atTop (𝓝 L) := by
  sorry

/-- If a sequence satisfies a linear recurrence with contraction coefficient,
then it converges. -/
lemma exists_limit_of_linear_recurrence_contraction
    (u : ℕ → ℝ) (a b : ℝ)
    (hcon : |a| < 1)
    (hrec : ∀ n, u (n+1) = a * u n + b) :
    ∃ L, Tendsto u atTop (𝓝 L) := by
  sorry