import Mathlib

/-- If two probability measures agree on all measurable sets, then they are equal
as `ProbabilityMeasure`s. -/
lemma ProbabilityMeasure.ext_mble
    {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : ∀ s : Set Ω, MeasurableSet s → (μ : Measure Ω) s = (ν : Measure Ω) s) :
    μ = ν := by
  sorry

/-- A real-valued probability measure on a finite type has support contained in the finite set. -/
lemma ProbabilityMeasure.support_subset_univ_finite
    {Ω : Type*} [Fintype Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (Measure.support (μ : Measure Ω)) ⊆ (Set.univ : Set Ω) := by
  sorry

/-- A probability measure with support contained in `{x}` is the Dirac measure at `x`. -/
lemma ProbabilityMeasure.eq_dirac_of_support_subset_singleton
    {Ω : Type*} [MeasurableSpace Ω] [T1Space Ω] {x : Ω}
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (h : Measure.support (μ : Measure Ω) ⊆ {x}) :
    (μ : Measure Ω) = Measure.dirac x := by
  sorry

/-- If a probability measure assigns mass `1` to a measurable set `s`, then it vanishes
on the complement of `s`. -/
lemma ProbabilityMeasure.measure_compl_eq_zero_of_measure_eq_one
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {s : Set Ω} (hs : MeasurableSet s) (hμs : (μ : Measure Ω) s = 1) :
    (μ : Measure Ω) sᶜ = 0 := by
  sorry

/-- A probability measure is determined by its values on a generating π-system. -/
lemma ProbabilityMeasure.eq_of_generateFrom_eq
    {Ω : Type*} [MeasurableSpace Ω]
    {P : Set (Set Ω)} (hP : IsPiSystem P)
    (hgen : ‹MeasurableSpace Ω› = .generateFrom P)
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : ∀ s ∈ P, (μ : Measure Ω) s = (ν : Measure Ω) s) :
    μ = ν := by
  sorry

/-- A probability measure is zero on any countable union of null sets. -/
lemma ProbabilityMeasure.measure_iUnion_null
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {ι : Type*} [Countable ι] {s : ι → Set Ω}
    (h : ∀ i, (μ : Measure Ω) (s i) = 0) :
    (μ : Measure Ω) (⋃ i, s i) = 0 := by
  sorry

/-- A probability measure cannot assign the same positive mass to infinitely many disjoint
measurable sets. -/
lemma ProbabilityMeasure.not_infinite_disjoint_of_equal_mass
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {ι : Type*} [Infinite ι] {s : ι → Set Ω}
    (hdisj : Pairwise (Disjoint on s))
    (hmeas : ∀ i, MeasurableSet (s i))
    {c : ℝ≥0∞} (hcpos : 0 < c)
    (hμ : ∀ i, (μ : Measure Ω) (s i) = c) :
    False := by
  sorry

/-- A probability measure on a measurable space is σ-finite. -/
lemma ProbabilityMeasure.sigmaFinite
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    SigmaFinite (μ : Measure Ω) := by
  sorry

/-- A probability measure is finite. -/
lemma ProbabilityMeasure.isFiniteMeasure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : Measure Ω).IsFiniteMeasure := by
  sorry

/-- A probability measure restricted to any set is a finite measure. -/
lemma ProbabilityMeasure.restrict_isFinite
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) (s : Set Ω) :
    ((μ : Measure Ω).restrict s).IsFiniteMeasure := by
  sorry

/-- For a probability measure, the measure of any set is at most `1` (as an `ℝ≥0∞`). -/
lemma ProbabilityMeasure.measure_le_one_ennreal
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) (s : Set Ω) :
    (μ : Measure Ω) s ≤ 1 := by
  sorry

/-- If a probability measure assigns mass zero to the union of two measurable sets, then each
of them has mass zero. -/
lemma ProbabilityMeasure.measure_union_eq_zero_iff
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {s t : Set Ω} (hs : MeasurableSet s) (ht : MeasurableSet t) :
    (μ : Measure Ω) (s ∪ t) = 0 ↔
      (μ : Measure Ω) s = 0 ∧ (μ : Measure Ω) t = 0 := by
  sorry

/-- A measurable function equal almost everywhere under a probability measure yields the same
integral. -/
lemma ProbabilityMeasure.integral_congr_ae
    {Ω : Type*} [MeasurableSpace Ω]
    {α : Type*} [NormedAddCommGroup α]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f g : Ω → α}
    (hf : Integrable f (μ : Measure Ω))
    (hg : Integrable g (μ : Measure Ω))
    (hfg : f =ᵐ[(μ : Measure Ω)] g) :
    ∫ x, f x ∂(μ : Measure Ω) = ∫ x, g x ∂(μ : Measure Ω) := by
  sorry

/-- A probability measure has integral of indicator of `s` equal to the measure of `s`. -/
lemma ProbabilityMeasure.integral_indicator_one
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {s : Set Ω} (hs : MeasurableSet s) :
    ∫ x, (s.indicator (fun _ => (1 : ℝ)) x) ∂(μ : Measure Ω)
      = ((μ : Measure Ω) s).toReal := by
  sorry

/-- If a random variable is almost surely zero under a probability measure, then its integral is
zero. -/
lemma ProbabilityMeasure.integral_eq_zero_of_ae_eq_zero
    {Ω : Type*} [MeasurableSpace Ω]
    {α : Type*} [NormedAddCommGroup α]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → α}
    (hf : Integrable f (μ : Measure Ω))
    (hzero : f =ᵐ[(μ : Measure Ω)] 0) :
    ∫ x, f x ∂(μ : Measure Ω) = 0 := by
  sorry

/-- The expectation of a constant random variable under a probability measure. -/
lemma ProbabilityMeasure.integral_const
    {Ω : Type*} [MeasurableSpace Ω]
    {α : Type*} [NormedAddCommGroup α] [NormedSpace ℝ α]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (c : α) :
    ∫ x, c ∂(μ : Measure Ω) = c := by
  sorry

/-- A probability measure composed with a measurable embedding can be interpreted as a
probability measure on the domain. -/
lemma ProbabilityMeasure.comp_measurableEmbedding
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω')
    (e : Ω ↪ Ω') (he : MeasurableEmbedding e) :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry

/-- The product of two probability measures is a probability measure on the product space. -/
lemma ProbabilityMeasure.prod
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω') :
    MeasureTheory.ProbabilityMeasure (Ω × Ω') := by
  sorry

/-- The marginal of a product probability measure on the first coordinate is the original
measure. -/
lemma ProbabilityMeasure.fst_marginal_prod
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω') :
    ((μ.prod ν : MeasureTheory.ProbabilityMeasure (Ω × Ω')) :
      Measure (Ω × Ω')).map Prod.fst
      = (μ : Measure Ω) := by
  sorry

/-- The marginal of a product probability measure on the second coordinate is the original
measure. -/
lemma ProbabilityMeasure.snd_marginal_prod
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω') :
    ((μ.prod ν : MeasureTheory.ProbabilityMeasure (Ω × Ω')) :
      Measure (Ω × Ω')).map Prod.snd
      = (ν : Measure Ω') := by
  sorry

/-- A probability measure induced by pushing forward along a measurable embedding has full
support. -/
lemma ProbabilityMeasure.pushforward_measurableEmbedding_support
    {Ω Ω' : Type*} [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (e : Ω ↪ Ω') (he : MeasurableEmbedding e) :
    IsClosed (Measure.support ((μ : Measure Ω).map e)) := by
  sorry

/-- A probability measure on a compact type is tight. -/
lemma ProbabilityMeasure.tight_of_compact
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    ∀ ε > (0 : ℝ≥0∞), ∃ K : Set Ω, IsCompact K ∧
      (μ : Measure Ω) Kᶜ ≤ ε := by
  sorry

/-- If a sequence of probability measures converges weakly to `μ`, then the integrals of a bounded
continuous nonnegative function converge. (A rephrasing of an existing theorem.) -/
lemma ProbabilityMeasure.tendsto_integral_boundedContinuousFunction
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (hμs : Tendsto μs F (𝓝 μ))
    (f : Ω →ᵇ ℝ≥0) :
    Tendsto (fun i => ∫⁻ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫⁻ x, f x ∂(μ : Measure Ω))) := by
  sorry

/-- A continuous bounded function is integrable against any probability measure. -/
lemma ProbabilityMeasure.integrable_boundedContinuousFunction
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω →ᵇ ℝ) :
    Integrable f (μ : Measure Ω) := by
  sorry

/-- The expectation of a bounded continuous function is uniformly bounded over all probability
measures. -/
lemma ProbabilityMeasure.integral_boundedContinuousFunction_le_norm
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω →ᵇ ℝ) :
    ‖∫ x, f x ∂(μ : Measure Ω)‖ ≤ ‖f‖ := by
  sorry

/-- A probability measure is weakly convergent if it converges on a dense set of bounded continuous
functions and is uniformly tight. (Portmanteau-like lemma, statement only.) -/
lemma ProbabilityMeasure.tendsto_of_tendsto_on_dense
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (D : Set (Ω →ᵇ ℝ))
    (hDdense : Dense D)
    (hclosed : IsClosed D)
    (hμs : ∀ f ∈ D, Tendsto (fun i => ∫ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫ x, f x ∂(μ : Measure Ω))))
    (htight : ∀ ε > (0 : ℝ), ∃ K : Set Ω, IsCompact K ∧
      ∀ i, (μs i : Measure Ω) Kᶜ ≤ ENNReal.ofReal ε) :
    Tendsto μs F (𝓝 μ) := by
  sorry

/-- Two probability measures on a Polish space that agree on all bounded continuous functions
are equal. -/
lemma ProbabilityMeasure.eq_of_forall_integral_eq
    {Ω : Type*} [TopologicalSpace Ω] [PolishSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : ∀ f : Ω →ᵇ ℝ,
      ∫ x, f x ∂(μ : Measure Ω) = ∫ x, f x ∂(ν : Measure Ω)) :
    μ = ν := by
  sorry

/-- A Dirac probability measure at `x` evaluated on a measurable set. -/
lemma ProbabilityMeasure.dirac_apply
    {Ω : Type*} [MeasurableSpace Ω] [DecidableEq Ω]
    (x : Ω) (s : Set Ω) :
    (⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩
      : MeasureTheory.ProbabilityMeasure Ω) s
      = (if x ∈ s then 1 else 0) := by
  sorry

/-- The pushforward of a Dirac probability measure under a measurable function is again Dirac. -/
lemma ProbabilityMeasure.map_dirac
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {f : Ω → Ω'} {x : Ω} (hf : AEMeasurable f (Measure.dirac x)) :
    (⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩
      : MeasureTheory.ProbabilityMeasure Ω).map hf
      = ⟨Measure.dirac (f x), Measure.dirac.isProbabilityMeasure⟩ := by
  sorry

/-- The pushforward of a product probability measure is the product of pushforwards
under independent maps. -/
lemma ProbabilityMeasure.map_prod
    {Ω Ω' Θ Θ' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [MeasurableSpace Θ] [MeasurableSpace Θ']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Θ)
    {f : Ω → Ω'} {g : Θ → Θ'}
    (hf : AEMeasurable f μ) (hg : AEMeasurable g ν) :
    ((μ.prod ν : MeasureTheory.ProbabilityMeasure (Ω × Θ)).map
      (hf.comp_measurable aemeasurable_fst)) =
    ((μ.map hf).prod (ν.map hg)) := by
  sorry

/-- The expectation of a nonnegative function is nonnegative. -/
lemma ProbabilityMeasure.integral_nonneg
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → ℝ} (hf : 0 ≤ f)
    (hint : Integrable f (μ : Measure Ω)) :
    0 ≤ ∫ x, f x ∂(μ : Measure Ω) := by
  sorry

/-- The expectation of the absolute value of a real random variable dominates the absolute value
of its expectation. -/
lemma ProbabilityMeasure.norm_integral_le_integral_norm
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω → ℝ)
    (hint : Integrable f (μ : Measure Ω)) :
    ‖∫ x, f x ∂(μ : Measure Ω)‖ ≤
      ∫ x, ‖f x‖ ∂(μ : Measure Ω) := by
  sorry

/-- If the integral of a nonnegative function under a probability measure is zero, then the
function is zero almost everywhere. -/
lemma ProbabilityMeasure.ae_eq_zero_of_lintegral_eq_zero
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → ℝ≥0∞}
    (hf : Measurable f)
    (h0 : ∫⁻ x, f x ∂(μ : Measure Ω) = 0) :
    f =ᵐ[(μ : Measure Ω)] 0 := by
  sorry

/-- Two probability measures equal on a π-system that generates the Borel σ-algebra on `ℝ`
are equal. -/
lemma ProbabilityMeasure.eq_of_real_piSystem
    (μ ν : MeasureTheory.ProbabilityMeasure ℝ)
    (P : Set (Set ℝ)) (hP : IsPiSystem P)
    (hgen : ‹MeasurableSpace ℝ› = .generateFrom P)
    (h : ∀ s ∈ P, (μ : Measure ℝ) s = (ν : Measure ℝ) s) :
    μ = ν := by
  sorry

/-- If a sequence of probability measures converges weakly and their supports are uniformly
bounded, then expectations of Lipschitz functions converge. -/
lemma ProbabilityMeasure.tendsto_integral_lipschitz
    {Ω : Type*} [PseudoMetricSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (hμs : Tendsto μs F (𝓝 μ))
    (L : ℝ≥0)
    (f : Ω →ᵇ ℝ)
    (hfL : LipschitzWith L f) :
    Tendsto (fun i => ∫ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫ x, f x ∂(μ : Measure Ω))) := by
  sorry

/-- If a finite measure is a probability measure, its normalized measure equals itself. -/
lemma FiniteMeasure.normalize_eq_self_of_isProbability
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.FiniteMeasure Ω)
    (h : IsProbabilityMeasure (μ : Measure Ω)) :
    μ.normalize.toFiniteMeasure = μ := by
  sorry

/-- Normalizing a finite measure supported on a set `s` yields a probability measure supported
on `s`. -/
lemma FiniteMeasure.support_normalize_subset
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω]
    [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.FiniteMeasure Ω)
    {s : Set Ω} (hs : Measure.support (μ : Measure Ω) ⊆ s) :
    Measure.support (μ.normalize : Measure Ω) ⊆ closure s := by
  sorry

/-- If `μ` is a probability measure, the normalization of its associated finite measure is `μ`
itself. -/
lemma ProbabilityMeasure.toFiniteMeasure_normalize_eq
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    μ.toFiniteMeasure.normalize = μ := by
  sorry

/-- The `map` of a probability measure under the identity is itself. -/
lemma ProbabilityMeasure.map_id
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    μ.map (aemeasurable_id) = μ := by
  sorry

/-- The `map` of a composition of functions equals the composition of `map`s. -/
lemma ProbabilityMeasure.map_comp
    {Ω Ω' Ω'' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω'] [MeasurableSpace Ω'']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → Ω'} {g : Ω' → Ω''}
    (hf : AEMeasurable f μ)
    (hg : AEMeasurable g (μ.map hf)) :
    (μ.map hf).map hg =
      μ.map (hg.comp_aemeasurable hf) := by
  sorry

/-- The `map` of a probability measure under a constant function is the Dirac measure. -/
lemma ProbabilityMeasure.map_const
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (x : Ω') :
    μ.map (aemeasurable_const x) =
      ⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩ := by
  sorry

/-- If `f` is almost everywhere equal to `g` under a probability measure, then their pushforward
measures coincide. -/
lemma ProbabilityMeasure.map_congr_ae
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f g : Ω → Ω'}
    (hf : AEMeasurable f μ)
    (hg : AEMeasurable g μ)
    (hfg : f =ᵐ[(μ : Measure Ω)] g) :
    μ.map hf = μ.map hg := by
  sorry

/-- If `f` is invertible and both `f` and `f⁻¹` are measurable, then the pushforward and pullback
operations for a probability measure are inverses. -/
lemma ProbabilityMeasure.map_symm
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω ≃ Ω')
    (hf : Measurable f) (hf' : Measurable f.symm) :
    μ.map (hf.aemeasurable) =
      ⟨(μ : Measure Ω).map f, (μ : Measure Ω).isProbabilityMeasure_map hf.aemeasurable⟩ := by
  sorry

/-- The support of the pushforward of a probability measure is contained in the image of the
support. -/
lemma ProbabilityMeasure.support_map_subset
    {Ω Ω' : Type*}
    [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → Ω'} (hf : Continuous f) :
    Measure.support ((μ : Measure Ω).map f) ⊆
      closure (f '' Measure.support (μ : Measure Ω)) := by
  sorry

/-- The pushforward of a probability measure along a closed embedding has support equal to the
image of the original support. -/
lemma ProbabilityMeasure.support_map_closedEmbedding
    {Ω Ω' : Type*}
    [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (e : Ω ↪ Ω') (he : ClosedEmbedding e)
    (hmeas : MeasurableEmbedding e) :
    Measure.support ((μ : Measure Ω).map e) =
      closure (e '' Measure.support (μ : Measure Ω)) := by
  sorry

/-- The expectation of a bounded continuous complex-valued function is continuous in the measure. -/
lemma ProbabilityMeasure.continuous_integral_boundedContinuousFunction_complex
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (f : Ω →ᵇ ℂ) :
    Continuous (fun μ : MeasureTheory.ProbabilityMeasure Ω =>
      ∫ x, f x ∂(μ : Measure Ω)) := by
  sorry

/-- If a probability measure is supported in a closed set `K`, then the support is contained
in `K`. -/
lemma ProbabilityMeasure.support_subset_of_restrict_univ_eq
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {K : Set Ω} (hK : IsClosed K)
    (hμ : (μ : Measure Ω).restrict K = (μ : Measure Ω)) :
    Measure.support (μ : Measure Ω) ⊆ K := by
  sorry

/-- If a probability measure has compact support, then the support is tight. -/
lemma ProbabilityMeasure.tight_of_compact_support
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (hK : IsCompact (Measure.support (μ : Measure Ω))) :
    ∀ ε > (0 : ℝ≥0∞), ∃ K : Set Ω, IsCompact K ∧
      (μ : Measure Ω) Kᶜ ≤ ε := by
  sorry

/-- The Wasserstein distance between two equal probability measures is zero. -/
lemma ProbabilityMeasure.wasserstein_self
    {Ω : Type*} [PseudoMetricSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    Real.toNNReal
      (infEdist (μ : Measure Ω) (μ : Measure Ω)) = 0 := by
  sorry

/-- If a sequence of probability measures converges weakly to a Dirac measure, then
the distributions converge in law to a constant random variable. -/
lemma ProbabilityMeasure.tendsto_toDirac
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {x : Ω}
    (hμs : Tendsto μs F (𝓝 ⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩)) :
    ∀ f : Ω →ᵇ ℝ,
      Tendsto (fun i => ∫ y, f y ∂(μs i : Measure Ω)) F (𝓝 (f x)) := by
  sorry

/-- Normalize the sum of two finite measures to obtain a probability measure. -/
lemma FiniteMeasure.normalize_add
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ ν : MeasureTheory.FiniteMeasure Ω) :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry

/-- If a finite measure is absolutely continuous with respect to a probability measure,
its normalization is also absolutely continuous. -/
lemma FiniteMeasure.absolutelyContinuous_normalize
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.FiniteMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω)
    (h : (μ : Measure Ω) ≪ (ν : Measure Ω)) :
    (μ.normalize : Measure Ω) ≪ (ν : Measure Ω) := by
  sorry

/-- If a finite measure is equivalent to a probability measure, its normalization is also
equivalent. -/
lemma FiniteMeasure.mutuallyAbsolutelyContinuous_normalize
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.FiniteMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω)
    (h : (μ : Measure Ω) ≪≫ (ν : Measure Ω)) :
    (μ.normalize : Measure Ω) ≪≫ (ν : Measure Ω) := by
  sorry

/-- The total mass of the sum of two finite measures is the sum of their masses. -/
lemma FiniteMeasure.mass_add
    {Ω : Type*} [MeasurableSpace Ω]
    (μ ν : MeasureTheory.FiniteMeasure Ω) :
    (μ + ν).mass = μ.mass + ν.mass := by
  sorry

/-- A probability measure on a discrete countable type is determined by its values on points. -/
lemma ProbabilityMeasure.ext_omega
    {Ω : Type*} [Countable Ω] [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : ∀ x : Ω, (μ : Measure Ω) {x} = (ν : Measure Ω) {x}) :
    μ = ν := by
  sorry

/-- On a countable type, a probability measure is a weighted sum of Dirac masses. -/
lemma ProbabilityMeasure.eq_tsum_dirac
    {Ω : Type*} [Countable Ω] [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : Measure Ω) =
      Measure.sum (fun x : Ω => (μ : Measure Ω) {x}) := by
  sorry

/-- A probability measure on `ℕ` is the distribution of a discrete random variable. -/
lemma ProbabilityMeasure.exists_sum_prob_nat
    (μ : MeasureTheory.ProbabilityMeasure ℕ) :
    ∑' n : ℕ, (μ : Measure ℕ) {n} = 1 := by
  sorry

/-- A probability measure composed with a measurable isomorphism yields another probability
measure given by the pullback. -/
lemma ProbabilityMeasure.comp_measurableEquiv
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω')
    (e : Ω ≃ᵐ Ω') :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry

/-- The expectation of a bounded continuous nonnegative function is Lipschitz in the measure
with respect to the total variation distance. -/
lemma ProbabilityMeasure.lipschitz_integral_testAgainstNN
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (f : Ω →ᵇ ℝ≥0)
    (L : ℝ)
    (hL : 0 ≤ L)
    (hLip : ∀ μ ν : MeasureTheory.ProbabilityMeasure Ω,
      ‖(μ.toFiniteMeasure.testAgainstNN f : ℝ≥0) -
       (ν.toFiniteMeasure.testAgainstNN f : ℝ≥0)‖ ≤
       Real.toNNReal L *
         ((μ : Measure Ω) - (ν : Measure Ω)).real.univ) :
    LipschitzWith (Real.toNNReal L)
      (fun μ : MeasureTheory.ProbabilityMeasure Ω =>
        μ.toFiniteMeasure.testAgainstNN f) := by
  sorry

/-- If a probability measure assigns zero mass to every singleton in a separable metric space,
it has no atoms. -/
lemma ProbabilityMeasure.isAtomless_of_singleton_zero
    {Ω : Type*} [MeasurableSpace Ω] [TopologicalSpace Ω]
    [OpensMeasurableSpace Ω] [SeparableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (h : ∀ x : Ω, (μ : Measure Ω) {x} = 0) :
    (μ : Measure Ω).IsAtomless := by
  sorry

/-- A probability measure on a compact metric space is Radon. -/
lemma ProbabilityMeasure.isRadon
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : Measure Ω).IsRadon := by
  sorry

/-- A probability measure on `ℝ` is tight. -/
lemma ProbabilityMeasure.tight_real
    (μ : MeasureTheory.ProbabilityMeasure ℝ) :
    ∀ ε > (0 : ℝ), ∃ R > (0 : ℝ),
      (μ : Measure ℝ) (Set.Icc (-R) R)ᶜ ≤ ENNReal.ofReal ε := by
  sorry

/-- The pushforward of a probability measure by a continuous proper map between metric spaces
is tight. -/
lemma ProbabilityMeasure.tight_map_proper
    {Ω Ω' : Type*}
    [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    [ProperSpace Ω'] [SigmaCompactSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → Ω'} (hf : Continuous f)
    (hproper : ProperMap f) :
    ∀ ε > (0 : ℝ≥0∞), ∃ K : Set Ω', IsCompact K ∧
      (μ : Measure Ω).map f Kᶜ ≤ ε := by
  sorry

/-- If `μ` is a probability measure and `A` is measurable with positive probability, then the
conditional measure `μ[|A]` normalized is a probability measure. -/
lemma ProbabilityMeasure.cond_isProbability
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {A : Set Ω} (hA : MeasurableSet A) (hpos : (μ : Measure Ω) A ≠ 0) :
    IsProbabilityMeasure ((μ : Measure Ω).restrict A) := by
  sorry

/-- The image of a probability measure under a measurable bijection with measurable inverse
is a probability measure equivalent to the original one. -/
lemma ProbabilityMeasure.map_equiv_measurePreserving
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (e : Ω ≃ Ω')
    (hmeas : Measurable e) (hmeas' : Measurable e.symm) :
    (μ : Measure Ω).map e ≪≫ (μ : Measure Ω) := by
  sorry

/-- If two probability measures are equivalent, then they agree on null sets. -/
lemma ProbabilityMeasure.null_sets_eq_of_equiv
    {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : (μ : Measure Ω) ≪≫ (ν : Measure Ω)) :
    {s : Set Ω | (μ : Measure Ω) s = 0}
      = {s : Set Ω | (ν : Measure Ω) s = 0} := by
  sorry

/-- A probability measure is determined up to null sets by its Radon–Nikodym derivative with
respect to another σ-finite measure. -/
lemma ProbabilityMeasure.eq_of_rn_deriv_eq
    {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    {ρ : Measure Ω} [SigmaFinite ρ]
    (hμ : (μ : Measure Ω) ≪ ρ)
    (hν : (ν : Measure Ω) ≪ ρ)
    (h : Measure.rnDeriv ρ (μ : Measure Ω)
        =ᵐ[ρ] Measure.rnDeriv ρ (ν : Measure Ω)) :
    μ = ν := by
  sorry

/-- A sequence of probability measures with uniformly integrable densities and convergent
integrals converges weakly. -/
lemma ProbabilityMeasure.tendsto_of_uniformIntegrable
    {Ω : Type*} [MeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (ρ : Measure Ω) [SigmaFinite ρ]
    (hs : ∀ i, (μs i : Measure Ω) ≪ ρ)
    (hμ : (μ : Measure Ω) ≪ ρ)
    (f : Ω → ℝ)
    (hint : ∀ i, Integrable f (μs i : Measure Ω))
    (hunif : MeasureTheory.UniformIntegrable (fun i x => f x) (fun i => (μs i : Measure Ω)))
    (hconv : Tendsto (fun i => ∫ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫ x, f x ∂(μ : Measure Ω)))) :
    Tendsto μs F (𝓝 μ) := by
  sorry

/-- A probability measure on a separable Hilbert space is tight. -/
lemma ProbabilityMeasure.tight_hilbert
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [SeparableSpace H] [CompleteSpace H]
    [MeasurableSpace H] [BorelSpace H]
    (μ : MeasureTheory.ProbabilityMeasure H) :
    ∀ ε > (0 : ℝ),
      ∃ K : Set H, IsClosed K ∧ IsBounded K ∧
      (μ : Measure H) Kᶜ ≤ ENNReal.ofReal ε := by
  sorry

/-- The convergence of finite measures in total variation and of their total mass implies the
weak convergence of their normalizations. -/
lemma FiniteMeasure.tendsto_normalize_of_tendsto_tv
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.FiniteMeasure Ω}
    {μ : MeasureTheory.FiniteMeasure Ω}
    (hμ : μ ≠ 0)
    (hTV : Tendsto (fun i => ((μs i : Measure Ω) - (μ : Measure Ω)).real.univ) F (𝓝 0))
    (hmass : Tendsto (fun i => (μs i).mass) F (𝓝 μ.mass)) :
    Tendsto (fun i => (μs i).normalize) F (𝓝 μ.normalize) := by
  sorry

/-- If a probability measure is invariant under a measurable transformation, then the pushforward
measure is equal to the original one. -/
lemma ProbabilityMeasure.invariant_of_measurePreserving
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {T : Ω → Ω}
    (hT : MeasurePreserving T (μ : Measure Ω) (μ : Measure Ω)) :
    (μ : Measure Ω).map T = (μ : Measure Ω) := by
  sorry

/-- If `μ` is a probability measure and `f` is a positive integrable function, then the measure
with density `f` normalized is a probability measure. -/
lemma ProbabilityMeasure.of_density_normalize
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω → ℝ≥0∞) (hf : Measurable f)
    (hint : ∫⁻ x, f x ∂(μ : Measure Ω) ≠ 0) :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry

/-- The barycenter (expectation) of a probability measure on a convex compact subset of a
topological vector space lies in that set. -/
lemma ProbabilityMeasure.barycenter_mem
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (μ : MeasureTheory.ProbabilityMeasure E)
    {K : Set E} (hKconv : Convex ℝ K) (hKcompact : IsCompact K)
    (hsupp : Measure.support (μ : Measure E) ⊆ K) :
    ∫ x, x ∂(μ : Measure E) ∈ K := by
  sorry