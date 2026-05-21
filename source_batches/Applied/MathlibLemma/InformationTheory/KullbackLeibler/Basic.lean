import Mathlib

/-- Symmetry of Kullback-Leibler divergence if and only if the measures are equal. -/
lemma InformationTheory.klDiv_symm_iff_eq {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ ↔ μ = ν := by
  sorry

/-- Nonnegativity of the real-valued KL divergence for finite measures. -/
lemma InformationTheory.toReal_klDiv_nonneg {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    0 ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence is zero iff its real part is zero for finite measures. -/
lemma InformationTheory.klDiv_eq_zero_iff_toReal_eq_zero {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = 0 ↔ (InformationTheory.klDiv μ ν).toReal = 0 := by
  sorry

/-- KL divergence is strictly positive for unequal finite measures. -/
lemma InformationTheory.klDiv_pos_of_ne {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμν : μ ≠ ν) :
    0 < (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence between two finite measures is finite. -/
lemma InformationTheory.klDiv_lt_top_of_isFinite {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν < ∞ := by
  sorry

/-- KL divergence between finite measures is zero iff measures are equal, real-valued form. -/
lemma InformationTheory.toReal_klDiv_eq_zero_iff_eq {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    (InformationTheory.klDiv μ ν).toReal = 0 ↔ μ = ν := by
  sorry

/-- KL divergence is invariant under adding the same finite measure on both sides. -/
lemma InformationTheory.klDiv_add_same {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    [InformationTheory.IsFiniteMeasure ρ]
    (hμρ : μ ⟂ ρ) (hνρ : ν ⟂ ρ) :
    InformationTheory.klDiv (μ + ρ) (ν + ρ) = InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence between zero and a nonzero finite measure is the mass of the second one. -/
lemma InformationTheory.klDiv_zero_left_toReal {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    (InformationTheory.klDiv 0 ν).toReal = ν.real Set.univ := by
  sorry

/-- KL divergence of two probability measures equals the integral of the log-likelihood ratio. -/
lemma InformationTheory.toReal_klDiv_prob {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [ProbabilityTheory.IsProbabilityMeasure μ]
    [ProbabilityTheory.IsProbabilityMeasure ν]
    (hμν : μ ≪ ν) (h_int : MeasureTheory.Integrable (InformationTheory.llr μ ν) μ) :
    (InformationTheory.klDiv μ ν).toReal =
      ∫ x, InformationTheory.llr μ ν x ∂μ := by
  sorry

/-- KL divergence between probability measures depends only on densities. -/
lemma InformationTheory.klDiv_eq_klDiv_of_rnDeriv_eq
    {α : Type*} [MeasurableSpace α]
    {μ₁ μ₂ ν₁ ν₂ : Measure α}
    [ProbabilityTheory.IsProbabilityMeasure μ₁]
    [ProbabilityTheory.IsProbabilityMeasure μ₂]
    [ProbabilityTheory.IsProbabilityMeasure ν₁]
    [ProbabilityTheory.IsProbabilityMeasure ν₂]
    (hμ : μ₁.rnDeriv ν₁ = μ₂.rnDeriv ν₂)
    (hν : ν₁ = ν₂) :
    InformationTheory.klDiv μ₁ ν₁ = InformationTheory.klDiv μ₂ ν₂ := by
  sorry

/-- KL divergence is invariant under measurable isomorphisms (pushforward). -/
lemma InformationTheory.klDiv_map_equiv {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (e : α ≃ᵐ β) (μ ν : Measure α) :
    InformationTheory.klDiv (Measure.map e μ) (Measure.map e ν) =
      InformationTheory.klDiv μ ν := by
  sorry

/-- Data-processing inequality for KL divergence under measurable functions. -/
lemma InformationTheory.klDiv_map_le {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (f : α → β) (hf : Measurable f) (μ ν : Measure α) :
    InformationTheory.klDiv (Measure.map f μ) (Measure.map f ν)
      ≤ InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence between product measures is bounded by sum of marginals' KL divergence. -/
lemma InformationTheory.klDiv_prod_le
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂]
    [InformationTheory.IsFiniteMeasure ν₁] [InformationTheory.IsFiniteMeasure ν₂] :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂)
      ≤ InformationTheory.klDiv μ₁ μ₂ + InformationTheory.klDiv ν₁ ν₂ := by
  sorry

/-- KL divergence between identical product measures splits as sum. -/
lemma InformationTheory.klDiv_prod_eq_add
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂]
    [InformationTheory.IsFiniteMeasure ν₁] [InformationTheory.IsFiniteMeasure ν₂]
    (h_ind₁ : (μ₁.prod ν₁) = μ₁.prod ν₁)
    (h_ind₂ : (μ₂.prod ν₂) = μ₂.prod ν₂) :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂) =
      InformationTheory.klDiv μ₁ μ₂ + InformationTheory.klDiv ν₁ ν₂ := by
  sorry

/-- Symmetry of KL divergence fails unless densities coincide a.e. -/
lemma InformationTheory.klDiv_eq_klDiv_symm_iff
    {α : Type*} [MeasurableSpace α] {μ ν : Measure α}
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ ↔
      (μ.rnDeriv ν =ᵐ[ν] 1 ∧ ν.rnDeriv μ =ᵐ[μ] 1) := by
  sorry

/-- KL divergence is monotone in the second argument under domination. -/
lemma InformationTheory.klDiv_mono_right {α : Type*} [MeasurableSpace α]
    {μ ν₁ ν₂ : Measure α} [InformationTheory.IsFiniteMeasure μ]
    (h : ν₁ ≪ ν₂) :
    InformationTheory.klDiv μ ν₂ ≤ InformationTheory.klDiv μ ν₁ := by
  sorry

/-- KL divergence is monotone in the first argument under domination. -/
lemma InformationTheory.klDiv_mono_left {α : Type*} [MeasurableSpace α]
    {μ₁ μ₂ ν : Measure α} [InformationTheory.IsFiniteMeasure ν]
    (h : μ₁ ≪ μ₂) :
    InformationTheory.klDiv μ₁ ν ≤ InformationTheory.klDiv μ₂ ν := by
  sorry

/-- KL divergence is lower semicontinuous w.r.t. weak convergence of probability measures. -/
lemma InformationTheory.klDiv_lowerSemicontinuous_weak
    {α : Type*} [TopologicalSpace α] [MeasurableSpace α]
    [BorelSpace α]
    (ν : Measure α) [ProbabilityTheory.IsProbabilityMeasure ν] :
    LowerSemicontinuous (fun μ : Measure α ↦
      (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- KL divergence is continuous in the first argument when densities vary continuously in L¹. -/
lemma InformationTheory.continuous_klDiv_of_L1
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    Continuous (fun (f : α → ℝ) ↦
      InformationTheory.klDiv (Measure.ofRealDensity ν f) ν) := by
  sorry

/-- Symmetry of KL divergence implies equality of Radon–Nikodym derivatives. -/
lemma InformationTheory.rnDeriv_eq_of_klDiv_symm
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (h : InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ)
    (hμν : μ ≪ ν) (hνμ : ν ≪ μ) :
    μ.rnDeriv ν =ᵐ[ν] 1 := by
  sorry

/-- Nonnegativity of `klFun`. -/
lemma InformationTheory.klFun_nonneg' (x : ℝ) (hx : 0 ≤ x) :
    0 ≤ InformationTheory.klFun x := by
  sorry

/-- Strict positivity of `klFun` away from 1. -/
lemma InformationTheory.klFun_pos_of_ne_one {x : ℝ} (hx : 0 < x) (hne : x ≠ 1) :
    0 < InformationTheory.klFun x := by
  sorry

/-- `klFun` is strictly convex on `(0, ∞)`. -/
lemma InformationTheory.strictConvexOn_klFun :
    StrictConvexOn ℝ (Set.Ioi (0 : ℝ)) InformationTheory.klFun := by
  sorry

/-- KL divergence is strictly convex in its first argument. -/
lemma InformationTheory.strictConvexOn_klDiv_left
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    StrictConvexOn ℝ {μ : Measure α | True}
      (fun μ ↦ (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- KL divergence is jointly convex in both arguments. -/
lemma InformationTheory.convexOn_klDiv
    {α : Type*} [MeasurableSpace α]
    [InformationTheory.IsFiniteMeasure (Measure.dirac (Classical.arbitrary α))] :
    ConvexOn ℝ
      {p : Measure α × Measure α | True}
      (fun p ↦ (InformationTheory.klDiv p.1 p.2).toReal) := by
  sorry

/-- Lower bound of KL divergence by squared total variation (Pinsker-type inequality). -/
lemma InformationTheory.pinsker_lowerBound
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    (Measure.dist μ ν) ^ 2
      ≤ 2 * (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence is zero iff the Radon–Nikodym derivative is a.e. 1. -/
lemma InformationTheory.klDiv_eq_zero_iff_rnDeriv_eq_one
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμν : μ ≪ ν) (hνμ : ν ≪ μ) :
    InformationTheory.klDiv μ ν = 0 ↔ μ.rnDeriv ν =ᵐ[ν] 1 := by
  sorry

/-- KL divergence between two Dirac measures. -/
lemma InformationTheory.klDiv_dirac_dirac
    {α : Type*} [MeasurableSpace α] [TopologicalSpace α] [BorelSpace α]
    (x y : α) :
    InformationTheory.klDiv (Measure.dirac x) (Measure.dirac y) =
      if x = y then 0 else ∞ := by
  sorry

/-- KL divergence between a Dirac measure and a probability measure. -/
lemma InformationTheory.klDiv_dirac_prob
    {α : Type*} [MeasurableSpace α]
    (x : α) (ν : Measure α) [ProbabilityTheory.IsProbabilityMeasure ν] :
    InformationTheory.klDiv (Measure.dirac x) ν =
      ENNReal.ofReal (Real.log (1 / ν.real {x})) := by
  sorry

/-- KL divergence between a probability measure and a Dirac measure. -/
lemma InformationTheory.klDiv_prob_dirac
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [ProbabilityTheory.IsProbabilityMeasure μ]
    (x : α) :
    InformationTheory.klDiv μ (Measure.dirac x) = ∞ := by
  sorry

/-- KL divergence with respect to a sub-σ-algebra is non-increasing (conditional expectation). -/
lemma InformationTheory.klDiv_condexp_le
    {α : Type*} [MeasurableSpace α]
    (m' : MeasurableSpace α) [MeasurableSingletonClass α]
    (μ ν : Measure α) :
    InformationTheory.klDiv (μ.trim m') (ν.trim m')
      ≤ InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence of normalized measures equals KL divergence of measures plus log masses. -/
lemma InformationTheory.klDiv_normalized
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμ : μ ≠ 0) (hν : ν ≠ 0) :
    InformationTheory.klDiv
        ((μ.real Set.univ)⁻¹ • μ)
        ((ν.real Set.univ)⁻¹ • ν)
      = InformationTheory.klDiv μ ν
        + ENNReal.ofReal (Real.log (μ.real Set.univ / ν.real Set.univ)) := by
  sorry

/-- Scaling both measures by the same positive constant does not change KL divergence. -/
lemma InformationTheory.klDiv_smul_smul
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (c : ℝ≥0∞) (hc : c ≠ 0) :
    InformationTheory.klDiv (c • μ) (c • ν) = InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence is invariant under restriction to a set with positive mass. -/
lemma InformationTheory.klDiv_restrict_normalized
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (s : Set α)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμs : μ s ≠ 0) (hνs : ν s ≠ 0) :
    InformationTheory.klDiv
        ((μ s)⁻¹ • μ.restrict s)
        ((ν s)⁻¹ • ν.restrict s)
      ≤ InformationTheory.klDiv μ ν := by
  sorry

/-- Monotone convergence of KL divergence along an increasing sequence of finite partitions. -/
lemma InformationTheory.klDiv_monotone_partitions
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (π : ℕ → Finset (Set α))
    (hpart : ∀ n, IsPartition (π n))
    (hmono : ∀ n, π n ⊆ π (n+1)) :
    Monotone (fun n ↦
      InformationTheory.klDiv
        (Measure.ofFinsetPartition μ (π n))
        (Measure.ofFinsetPartition ν (π n))) := by
  sorry

/-- Convergence of partition-based KL approximations to the true KL. -/
lemma InformationTheory.klDiv_limit_partitions
    {α : Type*} [MeasurableSpace α] [SeparableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (π : ℕ → Finset (Set α))
    (hpart : ∀ n, IsPartition (π n))
    (hmono : ∀ n, π n ⊆ π (n+1))
    (hgen : σ ≤ ⨆ n, MeasurableSpace.generateFrom (π n : Set (Set α))) :
    Tendsto (fun n ↦
      (InformationTheory.klDiv
        (Measure.ofFinsetPartition μ (π n))
        (Measure.ofFinsetPartition ν (π n))).toReal)
      atTop
      (𝓝 (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- Chain rule for KL divergence on product spaces with conditional measures. -/
lemma InformationTheory.klDiv_chain_rule
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure (α × β))
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂] :
    (InformationTheory.klDiv μ₁ μ₂).toReal =
      (InformationTheory.klDiv μ₁.fst μ₂.fst).toReal +
      ∫ x, (InformationTheory.klDiv (Measure.condKernel μ₁ x)
          (Measure.condKernel μ₂ x)).toReal ∂μ₁.fst := by
  sorry

/-- KL divergence is nonnegative for subprobability measures. -/
lemma InformationTheory.klDiv_subprob_nonneg
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (hμ : μ Set.univ ≤ 1) (hν : ν Set.univ ≤ 1) :
    0 ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence between subprobability measures is finite. -/
lemma InformationTheory.klDiv_subprob_lt_top
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (hμ : μ Set.univ ≤ 1) (hν : ν Set.univ ≤ 1) :
    InformationTheory.klDiv μ ν < ∞ := by
  sorry

/-- Uniform integrability condition sufficient for interchange of limit and KL divergence. -/
lemma InformationTheory.tendsto_klDiv_of_uniformIntegrable
    {α : Type*} [MeasurableSpace α]
    (μₙ νₙ μ ν : ℕ → Measure α)
    (hμ : ∀ n, InformationTheory.IsFiniteMeasure (μₙ n))
    (hν : ∀ n, InformationTheory.IsFiniteMeasure (νₙ n))
    (hconvμ : Tendsto μₙ atTop (𝓝 μ))
    (hconvν : Tendsto νₙ atTop (𝓝 ν))
    (hUI : ∀ ε > 0, ∃ δ > 0, ∀ n, μₙ n {x | |InformationTheory.llr (μₙ n) (νₙ n) x| ≥ δ} ≤ ε) :
    Tendsto (fun n ↦ (InformationTheory.klDiv (μₙ n) (νₙ n)).toReal) atTop
      (𝓝 (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- KL divergence of posterior vs prior is given by a mutual information integral. -/
lemma InformationTheory.klDiv_posterior_prior_eq_mutualInformation
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure (α × β))
    [InformationTheory.IsFiniteMeasure μ] :
    ∫ a, (InformationTheory.klDiv
      (Measure.condKernel μ a)
      μ.snd).toReal ∂μ.fst
      = (ProbabilityTheory.mutualInformation μ.fst μ.snd μ).toReal := by
  sorry

/-- KL divergence controls difference of expectations of bounded measurable functions. -/
lemma InformationTheory.abs_integral_sub_le_sqrt_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (f : α → ℝ) (hf : Measurable f)
    (hb : ∀ x, |f x| ≤ 1) :
    |∫ x, f x ∂μ - ∫ x, f x ∂ν| ≤
      Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- KL divergence between counting measures on finite types equals a discrete KL sum. -/
lemma InformationTheory.klDiv_count_discrete
    {α : Type*} [Fintype α]
    (p q : α → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete p)
      (Measure.ofDiscrete q)
      =
      ∑ a, ENNReal.ofReal (p a.toReal * Real.log (p a.toReal / q a.toReal)) := by
  sorry

/-- KL divergence is invariant under relabeling of a finite sample space. -/
lemma InformationTheory.klDiv_discrete_equiv
    {α β : Type*} [Fintype α] [Fintype β]
    (e : α ≃ β)
    (p : α → ℝ≥0∞) (q : α → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete p)
      (Measure.ofDiscrete q)
      =
      InformationTheory.klDiv
        (Measure.ofDiscrete (fun b ↦ p (e.symm b)))
        (Measure.ofDiscrete (fun b ↦ q (e.symm b))) := by
  sorry

/-- KL divergence is jointly lower semicontinuous in densities in L¹. -/
lemma InformationTheory.lowerSemicontinuous_klDiv_L1
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    LowerSemicontinuous (fun fg : (α → ℝ) × (α → ℝ) ↦
      InformationTheory.klDiv (Measure.ofRealDensity ν fg.1)
        (Measure.ofRealDensity ν fg.2)) := by
  sorry

/-- Jensen-type inequality for `klFun` under RN-derivatives. -/
lemma InformationTheory.klFun_Jensen_rnDeriv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (hμν : μ ≪ ν)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klFun (μ.real Set.univ / ν.real Set.univ)
      ≤ (1 / ν.real Set.univ) *
        (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence is nondecreasing in total mass of the first measure, fixing RN-derivative shape. -/
lemma InformationTheory.klDiv_mono_mass_left
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) (f : α → ℝ≥0∞)
    (c₁ c₂ : ℝ≥0∞) (hc : c₁ ≤ c₂) :
    InformationTheory.klDiv (c₁ • (Measure.ofDensity ν f))
        ν
      ≤ InformationTheory.klDiv (c₂ • (Measure.ofDensity ν f))
        ν := by
  sorry

/-- KL divergence is nonincreasing in total mass of the second measure, fixing RN-derivative shape. -/
lemma InformationTheory.klDiv_antitone_mass_right
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) (g : α → ℝ≥0∞)
    (c₁ c₂ : ℝ≥0∞) (hc : c₁ ≤ c₂) :
    InformationTheory.klDiv μ (c₂ • (Measure.ofDensity μ g))
      ≤ InformationTheory.klDiv μ (c₁ • (Measure.ofDensity μ g)) := by
  sorry

/-- KL divergence between normalized truncations tends to KL divergence of original measures. -/
lemma InformationTheory.tendsto_klDiv_truncation
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (s : ℕ → Set α) (hmono : Monotone s) (hUnion : (⋃ n, s n) = Set.univ)
    (hposμ : ∀ n, μ (s n) ≠ 0) (hposν : ∀ n, ν (s n) ≠ 0) :
    Tendsto (fun n ↦
      InformationTheory.klDiv
        ((μ (s n))⁻¹ • μ.restrict (s n))
        ((ν (s n))⁻¹ • ν.restrict (s n))).toReal
      atTop
      (𝓝 (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- Upper bound on KL divergence in terms of essential supremum of log-likelihood ratio. -/
lemma InformationTheory.klDiv_le_essSup_llr
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμν : μ ≪ ν) :
    (InformationTheory.klDiv μ ν).toReal
      ≤ μ.real Set.univ * Measure.essSup μ (fun x ↦ InformationTheory.llr μ ν x) := by
  sorry

/-- If KL divergence is finite, then the log-likelihood ratio is μ-integrable. -/
lemma InformationTheory.integrable_llr_of_klDiv_ne_top
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (h : InformationTheory.klDiv μ ν ≠ ∞) :
    MeasureTheory.Integrable (InformationTheory.llr μ ν) μ := by
  sorry

/-- If KL divergence is finite, then μ is absolutely continuous with respect to ν. -/
lemma InformationTheory.ac_of_klDiv_ne_top
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α}
    (h : InformationTheory.klDiv μ ν ≠ ∞) :
    μ ≪ ν := by
  sorry

/-- KL divergence controls Hellinger distance. -/
lemma InformationTheory.hellinger_le_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    ProbabilityTheory.hellinger μ ν ^ 2
      ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence is invariant under adding a ν-null measure to μ. -/
lemma InformationTheory.klDiv_add_null_left
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    (hρ : ρ ≪ ν) (hnρ : ρ = 0) :
    InformationTheory.klDiv (μ + ρ) ν = InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence is invariant under adding a μ-null measure to ν. -/
lemma InformationTheory.klDiv_add_null_right
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    (hμρ : μ ≪ ρ) (hnρ : ρ = 0) :
    InformationTheory.klDiv μ (ν + ρ) = InformationTheory.klDiv μ ν := by
  sorry

/-- Triangle inequality-like bound for KL divergence (asymmetric). -/
lemma InformationTheory.klDiv_triangle_like
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α) [InformationTheory.IsFiniteMeasure μ]
    [InformationTheory.IsFiniteMeasure ν] [InformationTheory.IsFiniteMeasure ρ] :
    (InformationTheory.klDiv μ ρ).toReal
      ≤ (InformationTheory.klDiv μ ν).toReal
        + (InformationTheory.klDiv ν ρ).toReal := by
  sorry

/-- KL divergence between measure and its convex combination with another measure, bound. -/
lemma InformationTheory.klDiv_convex_combination_le
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (θ : ℝ) (hθ : 0 ≤ θ) (hθ' : θ ≤ 1) :
    InformationTheory.klDiv μ ((θ : ℝ≥0∞) • μ + ((1 - θ) : ℝ≥0∞) • ν)
      ≤ ((1 - θ) : ℝ) * (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- Convexity of KL divergence in the second argument. -/
lemma InformationTheory.convex_klDiv_right
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [InformationTheory.IsFiniteMeasure μ] :
    Convex ℝ
      {ν : Measure α | True} := by
  sorry

/-- KL divergence of independent product of probability measures. -/
lemma InformationTheory.klDiv_independent_product
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [ProbabilityTheory.IsProbabilityMeasure μ₁]
    [ProbabilityTheory.IsProbabilityMeasure μ₂]
    [ProbabilityTheory.IsProbabilityMeasure ν₁]
    [ProbabilityTheory.IsProbabilityMeasure ν₂] :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂)
      = InformationTheory.klDiv μ₁ μ₂ + InformationTheory.klDiv ν₁ ν₂ := by
  sorry

/-- Equality case in data-processing inequality: recovery map implies equality of KL divergence. -/
lemma InformationTheory.klDiv_map_eq_of_markov_kernel_injective
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (K : α → Measure β)
    (hMarkov : ∀ x, ProbabilityTheory.IsProbabilityMeasure (K x))
    (μ ν : Measure α)
    (hrec : ∀ ρ : Measure β, ∃ L : β → Measure α,
      ProbabilityTheory.IsProbabilityMeasure (L (Classical.choice ⟨(Classical.arbitrary β)⟩)) ∧
      (Measure.bind (Measure.bind μ K) L) = μ ∧
      (Measure.bind (Measure.bind ν K) L) = ν) :
    InformationTheory.klDiv (Measure.bind μ K) (Measure.bind ν K)
      = InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence is nondecreasing under refinement of conditioning sigma-algebras. -/
lemma InformationTheory.klDiv_conditional_mono
    {α : Type*} [MeasurableSpace α]
    (m₁ m₂ : MeasurableSpace α) (h : m₁ ≤ m₂)
    (μ ν : Measure α) :
    InformationTheory.klDiv (μ.trim m₁) (ν.trim m₁)
      ≤ InformationTheory.klDiv (μ.trim m₂) (ν.trim m₂) := by
  sorry

/-- KL divergence is invariant under measure-preserving bijections. -/
lemma InformationTheory.klDiv_measurePreserving_equiv
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (e : α ≃ᵐ β)
    (μ ν : Measure α)
    (hmeas : Measure.map e μ = μ)
    (hnmeas : Measure.map e ν = ν) :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv μ ν := by
  sorry

/-- KL divergence between two measures with equal support is finite. -/
lemma InformationTheory.klDiv_lt_top_of_same_support
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (h : μ.support = ν.support)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν < ∞ := by
  sorry

/-- If KL divergence is small, RN-derivative is close to 1 in L¹. -/
lemma InformationTheory.L1_dist_rnDeriv_le_sqrt_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (hμν : μ ≪ ν)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    ∫ x, |(μ.rnDeriv ν x).toReal - 1| ∂ν
      ≤ Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- KL divergence between two mutually singular measures is infinite unless both zero. -/
lemma InformationTheory.klDiv_infinite_of_mutuallySingular
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (h : μ ⟂ ν)
    (hμ : μ ≠ 0) (hν : ν ≠ 0) :
    InformationTheory.klDiv μ ν = ∞ := by
  sorry

/-- Continuity of KL divergence under dominated convergence of densities. -/
lemma InformationTheory.tendsto_klDiv_of_tendsto_rnDeriv
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν]
    (fₙ f : ℕ → α → ℝ)
    (hpos : ∀ n x, 0 ≤ fₙ n x) (hposf : ∀ x, 0 ≤ f x)
    (hconv : ∀ᵐ x ∂ν, Tendsto (fun n ↦ fₙ n x) atTop (𝓝 (f x)))
    (hdom : ∃ g, (∀ x, 0 ≤ g x) ∧
      (∀ n, ∀ᵐ x ∂ν, InformationTheory.klFun (fₙ n x) ≤ g x) ∧
      (∀ᵐ x ∂ν, InformationTheory.klFun (f x) ≤ g x)) :
    Tendsto (fun n ↦
      (InformationTheory.klDiv
        (Measure.ofRealDensity ν (fₙ n))
        ν).toReal) atTop
      (𝓝 (InformationTheory.klDiv (Measure.ofRealDensity ν f) ν).toReal) := by
  sorry

/-- KL divergence equals zero on each independent component iff the joint measures are equal. -/
lemma InformationTheory.klDiv_prod_eq_zero_iff
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂]
    [InformationTheory.IsFiniteMeasure ν₁] [InformationTheory.IsFiniteMeasure ν₂] :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂) = 0
      ↔ InformationTheory.klDiv μ₁ μ₂ = 0 ∧
         InformationTheory.klDiv ν₁ ν₂ = 0 := by
  sorry

/-- If KL divergence is zero between conditionals, then the conditional kernels are equal a.e. -/
lemma InformationTheory.condKernel_eq_of_klDiv_zero
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure (α × β))
    (K₁ K₂ : α → Measure β)
    (h₁ : μ = Measure.bind μ.fst K₁)
    (h₂ : μ = Measure.bind μ.fst K₂)
    (h0 : ∀ᵐ x ∂μ.fst, InformationTheory.klDiv (K₁ x) (K₂ x) = 0) :
    ∀ᵐ x ∂μ.fst, K₁ x = K₂ x := by
  sorry

/-- KL divergence between mutually absolutely continuous measures is symmetric iff densities equal. -/
lemma InformationTheory.klDiv_symm_iff_rnDeriv_eq
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (hμν : μ ≪ ν) (hνμ : ν ≪ μ)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ
      ↔ μ.rnDeriv ν =ᵐ[ν] ν.rnDeriv μ := by
  sorry

/-- If KL divergence is bounded by ε, then total variation is bounded by √(2ε). -/
lemma InformationTheory.dist_le_sqrt_two_mul_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    Measure.dist μ ν
      ≤ Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
  sorry

/-- KL divergence is lower bounded by squared Hellinger distance up to a constant. -/
lemma InformationTheory.hellinger_sq_le_c_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    ProbabilityTheory.hellinger μ ν ^ 2
      ≤ 4 * (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence between a measure and its projection onto a sub-sigma-algebra. -/
lemma InformationTheory.klDiv_projection
    {α : Type*} [MeasurableSpace α]
    (m' : MeasurableSpace α) (μ : Measure α)
    [InformationTheory.IsFiniteMeasure μ] :
    InformationTheory.klDiv μ (μ.trim m') =
      ENNReal.ofReal (∫ x, InformationTheory.klFun
        (Measure.rnDeriv (μ.trim m') μ x).toReal ∂μ) := by
  sorry

/-- KL divergence is invariant under completion of the σ-algebra. -/
lemma InformationTheory.klDiv_iSup_comap_subtype
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) :
    InformationTheory.klDiv μ ν =
      InformationTheory.klDiv μ.toOuterMeasure.toMeasure
        ν.toOuterMeasure.toMeasure := by
  sorry

/-- KL divergence with respect to counting measure on ℕ as a discrete relative entropy. -/
lemma InformationTheory.klDiv_count_ennreal_nat
    (p q : ℕ → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete p)
      (Measure.ofDiscrete q)
      =
      ∑' n, ENNReal.ofReal (p n.toReal * Real.log (p n.toReal / q n.toReal)) := by
  sorry

/-- Fano's inequality via KL divergence. -/
lemma InformationTheory.fano_inequality
    {α β : Type*} [Fintype α] [MeasurableSpace β]
    (μ : Measure (α × β))
    [InformationTheory.IsFiniteMeasure μ] :
    ProbabilityTheory.conditionalEntropy μ.fst μ.snd ≤
      ProbabilityTheory.mutualInformation μ.fst μ.snd μ
      + ENNReal.ofReal (Real.log (Fintype.card α - 1)) := by
  sorry

/-- KL divergence controls misclassification probability in hypothesis testing. -/
lemma InformationTheory.hypothesis_testing_bound
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (A : Set α) :
    μ A + Real.exp (- (InformationTheory.klDiv μ ν).toReal) * ν Aᶜ ≥ 1 := by
  sorry

/-- Chernoff information is upper bounded by KL divergence. -/
lemma InformationTheory.chernoff_le_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [ProbabilityTheory.IsProbabilityMeasure μ]
    [ProbabilityTheory.IsProbabilityMeasure ν] :
    ProbabilityTheory.chernoffInformation μ ν
      ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry

/-- KL divergence along stochastic matrix action on discrete distributions is contractive. -/
lemma InformationTheory.klDiv_markov_matrix_le
    {α β : Type*} [Fintype α] [Fintype β]
    (P : α → β → ℝ≥0∞)
    (hrow : ∀ a, ∑ b, P a b = 1)
    (hpos : ∀ a b, 0 ≤ P a b.toReal)
    (p q : α → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete (fun b ↦ ∑ a, p a * P a b))
      (Measure.ofDiscrete (fun b ↦ ∑ a, q a * P a b))
      ≤ InformationTheory.klDiv (Measure.ofDiscrete p) (Measure.ofDiscrete q) := by
  sorry

/-- KL divergence is additive under independent repetitions. -/
lemma InformationTheory.klDiv_pow_product
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    [ProbabilityTheory.IsProbabilityMeasure μ]
    [ProbabilityTheory.IsProbabilityMeasure ν]
    (n : ℕ) :
    InformationTheory.klDiv (Measure.pi (fun (_ : Fin n) ↦ μ))
      (Measure.pi (fun (_ : Fin n) ↦ ν))
      = n • InformationTheory.klDiv μ ν := by
  sorry