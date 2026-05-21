import Mathlib

/-- If the group action is ergodic, then the only a.e.-invariant measurable subsets
are null or conull. -/
lemma ergodicSMul_measurableSet_eq_null_or_compl_null
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [ErgodicSMul G α μ] {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    μ s = 0 ∨ μ sᶜ = 0 := by
  sorry

/-- If an additive action is ergodic, then the only a.e.-invariant measurable subsets
are null or conull. -/
lemma ergodicVAdd_measurableSet_eq_null_or_compl_null
    {G α : Type*} [VAdd G α] [MeasurableSpace α] (μ : Measure α)
    [ErgodicVAdd G α μ] {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ g : G, (g +ᵥ ·) ⁻¹' s =ᵐ[μ] s) :
    μ s = 0 ∨ μ sᶜ = 0 := by
  sorry

/-- In an ergodic scalar action, a measurable a.e.-invariant function to a discrete
type is almost surely constant. -/
lemma ergodicSMul_ae_eq_const_of_discrete_codomain
    {G α β : Type*} [SMul G α] [MeasurableSpace α]
    [MeasureSpace α] (μ : Measure α := by volume_tac)
    [ErgodicSMul G α μ] [MeasurableSpace β] [Fintype β]
    [DecidableEq β] {f : α → β}
    (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∃ b : β, f =ᵐ[μ] fun _ => b := by
  sorry

/-- Additive version: in an ergodic additive action, a measurable a.e.-invariant
function to a finite type is a.s. constant. -/
lemma ergodicVAdd_ae_eq_const_of_discrete_codomain
    {G α β : Type*} [VAdd G α] [MeasurableSpace α]
    [MeasureSpace α] (μ : Measure α := by volume_tac)
    [ErgodicVAdd G α μ] [MeasurableSpace β] [Fintype β]
    [DecidableEq β] {f : α → β}
    (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g +ᵥ x) =ᵐ[μ] f) :
    ∃ b : β, f =ᵐ[μ] fun _ => b := by
  sorry

/-- Under an ergodic action, an indicator function of an a.e.-invariant set has
almost surely constant value. -/
lemma ergodicSMul_indicator_ae_const
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    ∃ c : ℝ, (indicator (fun x => x ∈ s) (fun _ => (1 : ℝ))) =ᵐ[μ] fun _ => c := by
  sorry

/-- If a measurable set is invariant under a subgroup `H` and the subgroup action
is ergodic with respect to `μ.restrict s`, then the set has full or zero measure. -/
lemma ergodicSMul_subgroup_restrict_null_or_full
    {G α : Type*} [Group G] [MulAction G α] [MeasurableSpace α]
    (μ : Measure α) (H : Subgroup G)
    [SMulInvariantMeasure G α μ]
    [ErgodicSMul H α (μ.restrict s)]
    {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ h : H, (h • ·) ⁻¹' s =ᵐ[μ] s) :
    μ s = 0 ∨ μ s = μ univ := by
  sorry

/-- If the trivial group acts on `α`, then ergodicity means that measurable
sets are null or conull. -/
lemma ergodicSMul_pUnit_iff
    {α : Type*} [MeasurableSpace α] (μ : Measure α) :
    ErgodicSMul PUnit α μ ↔
      ∀ s : Set α, MeasurableSet s → (μ s = 0 ∨ μ sᶜ = 0) := by
  sorry

/-- Product of two ergodic actions is ergodic for the product group and product
measure. -/
lemma ergodicSMul_prod_of_ergodic
    {G₁ G₂ α₁ α₂ : Type*}
    [SMul G₁ α₁] [SMul G₂ α₂] [MeasurableSpace α₁] [MeasurableSpace α₂]
    (μ₁ : Measure α₁) (μ₂ : Measure α₂)
    [ErgodicSMul G₁ α₁ μ₁] [ErgodicSMul G₂ α₂ μ₂] :
    ErgodicSMul (G₁ × G₂) (α₁ × α₂) (μ₁.prod μ₂) := by
  sorry

/-- Additive product version of `ergodicSMul_prod_of_ergodic`. -/
lemma ergodicVAdd_prod_of_ergodic
    {G₁ G₂ α₁ α₂ : Type*}
    [VAdd G₁ α₁] [VAdd G₂ α₂]
    [MeasurableSpace α₁] [MeasurableSpace α₂]
    (μ₁ : Measure α₁) (μ₂ : Measure α₂)
    [ErgodicVAdd G₁ α₁ μ₁] [ErgodicVAdd G₂ α₂ μ₂] :
    ErgodicVAdd (G₁ × G₂) (α₁ × α₂) (μ₁.prod μ₂) := by
  sorry

/-- Ergodicity is preserved under measure equivalence if the action is compatible
with the equivalence. -/
lemma ergodicSMul_of_measurePreserving_equiv
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) (ν : Measure β)
    (e : α ≃ᵐ β)
    (he : ∀ g : G, (fun x => g • e.symm x) = (fun x => e (g • x)))
    [ErgodicSMul G α μ]
    (hmeas : Measure.map e μ = ν) :
    ErgodicSMul G β ν := by
  sorry

/-- If the pushforward of a measure under an equivariant map has an ergodic action,
then the original action is ergodic under mild assumptions. -/
lemma ergodicSMul_of_pushforward
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) (f : α → β)
    (hf_meas : Measurable f)
    (hf_equiv : ∀ g x, f (g • x) = g • f x)
    [hμ : SMulInvariantMeasure G α μ]
    [ErgodicSMul G β (Measure.map f μ)]
    (h_surj : ∀ᵐ y ∂(Measure.map f μ), ∃ x, f x = y) :
    ErgodicSMul G α μ := by
  sorry

/-- For a finite group action that is measure-preserving, ergodicity is equivalent
to every invariant measurable set having measure 0 or 1 (for a probability measure). -/
lemma ergodicSMul_iff_probMeasure_finiteGroup
    {G α : Type*} [Group G] [Fintype G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    (hprob : μ univ = 1)
    [SMulInvariantMeasure G α μ] :
    ErgodicSMul G α μ ↔
      ∀ s : Set α, MeasurableSet s →
        (∀ g : G, g • s =ᵐ[μ] s) →
        (μ s = 0 ∨ μ s = 1) := by
  sorry

/-- If an ergodic action preserves a probability measure, then every bounded
a.e.-invariant function has constant integral. -/
lemma integral_eq_const_of_ergodicSMul_invariant
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    (hf_bdd : ∃ C, ∀ᵐ x ∂μ, ‖f x‖ ≤ C) :
    ∃ c : ℝ, f =ᵐ[μ] fun _ => c ∧ ∫ x, f x ∂μ = c := by
  sorry

/-- In an ergodic action preserving a probability measure, the integral of a
G-invariant integrable function is equal to its essential infimum and essential supremum. -/
lemma integral_eq_essInf_eq_essSup_of_ergodicSMul
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∫ x, f x ∂μ = essInf (μ := μ) f ∧
    ∫ x, f x ∂μ = essSup (μ := μ) f := by
  sorry

/-- A non-constant measurable function that is G-invariant under an ergodic action
cannot exist (for countable codomain). -/
lemma ergodicSMul_no_nontrivial_invariant_measurable_fun
    {G α β : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    [MeasurableSpace β] [Countable β] [DecidableEq β]
    {f : α → β} (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    (∃ b, f =ᵐ[μ] fun _ => b) := by
  sorry

/-- If the action of `G` is ergodic and a subgroup `H` has a dense orbit for almost
every point, then the `H`-action is also ergodic. -/
lemma ergodicSMul_subgroup_of_dense_orbits
    {G α : Type*} [TopologicalSpace α] [MeasurableSpace α]
    [Group G] [MulAction G α] [SMulInvariantMeasure G α μ]
    (μ : Measure α) [ErgodicSMul G α μ]
    (H : Subgroup G)
    (h_dense : ∀ᵐ x ∂μ, Closure (H.orbit x) = univ) :
    ErgodicSMul H α μ := by
  sorry

/-- Ergodicity of the `IterateMulAct` action implies that every measurable
forward-invariant set for `f` has null or full measure. -/
lemma ergodicSMul_iterateMulAct_forward_invariant_null_or_full
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    (h_erg : ErgodicSMul (IterateMulAct f) α μ)
    {s : Set α} (hs_meas : MeasurableSet s)
    (h_forw : f ⁻¹' s ⊆ s) :
    μ s = 0 ∨ μ s = μ univ := by
  sorry

/-- For a measure-preserving map `f`, ergodicity of the `IterateMulAct` action
is equivalent to `f` being ergodic. (variant using `SMulInvariantMeasure`). -/
lemma ergodicSMul_iterateMulAct_iff_ergodic_of_measurePreserving
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    (hf_pres : MeasurePreserving f μ μ) :
    ErgodicSMul (IterateMulAct f) α μ ↔ Ergodic f μ := by
  sorry

/-- If `μ` is invariant under a group action and the action is ergodic, then
`μ` is an extremal point in the space of invariant probability measures. -/
lemma ergodicSMul_extremePoint_probability
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [ErgodicSMul G α μ] :
    IsExtremePoint {ν : Measure α | IsProbabilityMeasure ν ∧ SMulInvariantMeasure G α ν}
      μ := by
  sorry

/-- If `μ` is an extremal invariant probability measure, and the action is
jointly measurable, then it is ergodic. -/
lemma ergodicSMul_of_extremePoint_probability
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [SMulInvariantMeasure G α μ]
    (h_ext : IsExtremePoint {ν : Measure α | IsProbabilityMeasure ν ∧
        SMulInvariantMeasure G α ν} μ)
    (hmeas : ∀ g : G, Measurable fun x : α => g • x) :
    ErgodicSMul G α μ := by
  sorry

/-- If `μ` and `ν` are equivalent measures and the action is ergodic for `μ`,
then it is ergodic for `ν`. -/
lemma ergodicSMul_of_measure_equiv
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ ν : Measure α) [ErgodicSMul G α μ]
    (h_equiv : μ ≪≫ ν) :
    ErgodicSMul G α ν := by
  sorry

/-- If the action is ergodic for a probability measure, then any invariant
integrable function has zero variance. -/
lemma ergodicSMul_var_eq_zero_of_invariant
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∫ x, (f x - ∫ y, f y ∂μ)^2 ∂μ = 0 := by
  sorry

/-- If a measurable function is invariant under a dense subgroup action that is
ergodic, then it is almost surely constant. -/
lemma ergodicSMul_ae_const_of_dense_subgroup_invariant
    {G α : Type*} [Group G] [MulAction G α] [TopologicalSpace G]
    [TopologicalSpace α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (H : Subgroup G) (hH_dense : Dense (H : Set G))
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ h : H, f ∘ (fun x => (h : G) • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry

/-- In an ergodic action, if a measurable function is invariant under a nontrivial
one-parameter subgroup of a topological group, then it is almost surely constant. -/
lemma ergodicSMul_ae_const_of_oneParamSubgroup_invariant
    {G α : Type*} [TopologicalSpace G] [MeasurableSpace α]
    [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (φ : ℝ → G) (hφ_hom : IsClosedMap φ)
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ t, f ∘ (fun x => φ t • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry

/-- If every invariant measurable subset is trivial, then the action is ergodic. -/
lemma ergodicSMul_of_invariantSets_trivial
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [SMulInvariantMeasure G α μ]
    (h : ∀ s : Set α, MeasurableSet s →
        (∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) →
        μ s = 0 ∨ μ sᶜ = 0) :
    ErgodicSMul G α μ := by
  sorry

/-- For an ergodic action, any invariant σ-algebra is trivial modulo null sets. -/
lemma ergodicSMul_subsigmaInvariant_trivial
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {m' : MeasurableSpace α}
    (hm' : m' ≤ ‹MeasurableSpace α›)
    (h_inv : ∀ g : G, (MeasurableEmbedding fun x : α => g • x).comp_measurableSpace
        ≤ m') :
    (m' = ⊥ ∨ m' = ⊤) := by
  sorry

/-- If a group action is ergodic, then every invariant finite partition of `α`
has exactly one part of positive measure. -/
lemma ergodicSMul_partition_single_positive
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {ι : Type*} [Fintype ι] (P : ι → Set α)
    (hP_meas : ∀ i, MeasurableSet (P i))
    (hP_disj : Pairwise (Disjoint on P))
    (hP_cover : (⋃ i, P i) = univ)
    (hP_invar : ∀ g i, (g • ·) ⁻¹' P i =ᵐ[μ] P i) :
    ∃! i, μ (P i) ≠ 0 := by
  sorry

/-- For an ergodic action on a probability space, the action is mixing at least
along a subsequence if a weak mixing condition holds. (informal statement). -/
lemma ergodicSMul_mixing_subseq_of_weakMixing
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (h_weak : ∀ s t, MeasurableSet s → MeasurableSet t →
      (∃ subseq : ℕ → G, Tendsto (fun n => μ ((subseq n) • s ∩ t)) atTop
        (𝓝 (μ s * μ t)))) :
    True := by
  -- placeholder lemma capturing an advanced mixing concept
  sorry

/-- If a `ℤ`-action by iterations of `f` is ergodic, then so is the `ℕ`-action
by forward iterations. -/
lemma ergodicSMul_nat_of_int
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    [ErgodicSMul ℤ α μ] [Mul α] :
    ErgodicSMul ℕ α μ := by
  sorry

/-- If the action of a semigroup is ergodic and extends to a group action that
is measure-preserving, then the group action is also ergodic. -/
lemma ergodicSMul_group_of_semigroup
    {S G α : Type*} [Semigroup S] [Group G] [MulAction S α] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [SMulInvariantMeasure G α μ]
    [ErgodicSMul S α μ]
    (h_ext : ∀ s : S, ∃ g : G, (fun x => s • x) = fun x => g • x) :
    ErgodicSMul G α μ := by
  sorry

/-- If `μ` is invariant under two commuting ergodic group actions, then the
product action is also ergodic. -/
lemma ergodicSMul_of_commuting_actions
    {G H α : Type*} [Group G] [Group H] [Mul α]
    [MulAction G α] [MulAction H α] [MeasurableSpace α]
    (μ : Measure α)
    [SMulInvariantMeasure G α μ] [SMulInvariantMeasure H α μ]
    [ErgodicSMul G α μ] [ErgodicSMul H α μ]
    (h_comm : ∀ g h x, g • (h • x) = h • (g • x)) :
    ErgodicSMul (G × H) α μ := by
  sorry

/-- If an ergodic action preserves a finite measure, then almost every point has
dense orbit in the support of `μ`. -/
lemma ergodicSMul_dense_orbit_ae
    {G α : Type*} [Group G] [MulAction G α]
    [TopologicalSpace α] [MeasurableSpace α]
    (μ : Measure α) [FiniteMeasure μ] [ErgodicSMul G α μ]
    (h_meas : ∀ g : G, Measurable (fun x : α => g • x)) :
    ∀ᵐ x ∂μ, Closure (MulAction.orbit G x) = support μ := by
  sorry

/-- In an ergodic action on a compact metric space with full support, the orbit
of almost every point is dense. -/
lemma ergodicSMul_dense_orbit_ae_of_fullSupport
    {G α : Type*} [Group G] [MulAction G α]
    [TopologicalSpace α] [CompactSpace α] [MeasurableSpace α]
    [MetricSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (h_full : support μ = univ)
    (h_meas : ∀ g : G, Measurable (fun x : α => g • x)) :
    ∀ᵐ x ∂μ, Closure (MulAction.orbit G x) = univ := by
  sorry

/-- If the action is ergodic and a set is invariant up to null sets, then its
indicator function is almost surely constant. -/
lemma ergodicSMul_indicator_invariant_ae_const
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ g : G, ((g • ·) ⁻¹' s) ∆ s ⊆ {x | x ∈ s}ᶜ) :
    ∃ c : ℝ, indicator s (fun _ => (1 : ℝ)) =ᵐ[μ] fun _ => c := by
  sorry

/-- In an ergodic action, any invariant measurable function with values in
a separable metric space is essentially constant on each connected component
of its essential range. -/
lemma ergodicSMul_ae_component_const
    {G α β : Type*} [SMul G α] [MeasurableSpace α]
    [TopologicalSpace β] [MeasurableSpace β]
    [SecondCountableTopology β] [T1Space β]
    (μ : Measure α) [ErgodicSMul G α μ]
    {f : α → β} (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∀ C ∈ ConnectedComponents (essRange f μ),
      ∃ b ∈ C, f =ᵐ[μ] fun _ => b := by
  sorry

/-- If an ergodic action preserves a probability measure, then every invariant
L²-function is almost surely constant. -/
lemma ergodicSMul_L2_invariant_const
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_sq_int : Integrable (fun x => (f x)^2) μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry

/-- In an ergodic action, if a sequence of functions is uniformly bounded and
asymptotically invariant, then any weak limit is constant. -/
lemma ergodicSMul_asymptotically_invariant_limit_const
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : ℕ → α → ℝ}
    (hf_meas : ∀ n, Measurable (f n))
    (hf_bdd : ∃ C, ∀ n, ∀ᵐ x ∂μ, ‖f n x‖ ≤ C)
    (hf_asym : ∀ g : G, Tendsto (fun n => ∫ x, ‖f n (g • x) - f n x‖ ∂μ) atTop (𝓝 0))
    (h_weak : ∃ f_lim, True) :
    True := by
  -- placeholder capturing a qualitative principle
  sorry

/-- For an ergodic action, the only invariant element of `L^p` is a constant
function. -/
lemma ergodicSMul_Lp_invariant_const
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    (p : ℝ≥0∞) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_Lp : Memℒp f p μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry

/-- If an action is ergodic and the measure is σ-finite, then for every invariant
integrable function the integral over every invariant set is proportional to the
measure of the set. -/
lemma ergodicSMul_integral_on_invariant_proportional
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [SigmaFinite μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    ∫ x in s, f x ∂μ =
      (μ s / μ univ) * ∫ x, f x ∂μ := by
  sorry

/-- Under ergodicity, if a measure is invariant and finite on compact sets,
then recurrent points form a full measure subset. -/
lemma ergodicSMul_recurrence_fullMeasure
    {G α : Type*} [Group G] [MulAction G α]
    [TopologicalSpace α] [MeasurableSpace α] (μ : Measure α)
    [LocallyFiniteMeasure μ] [ErgodicSMul G α μ]
    (h_meas : ∀ g : G, Measurable (fun x : α => g • x)) :
    μ {x | ∀ U ∈ 𝓝 x, (∃ g ≠ (1 : G), g • x ∈ U)}ᶜ = 0 := by
  sorry

/-- In an ergodic action on a probability space, if a function is invariant and
nonnegative, its integral is either zero or positive and its support is conull. -/
lemma ergodicSMul_nonneg_invariant_integral_pos_iff_conull_support
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_nonneg : ∀ᵐ x ∂μ, 0 ≤ f x)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    (∫ x, f x ∂μ = 0 ∨ μ {x | f x ≠ 0}ᶜ = 0) := by
  sorry

/-- If an action is ergodic and the measure is finite, then almost every point
is generic for the empirical averages along any Følner sequence (amenable case). -/
lemma ergodicSMul_generic_points_folner
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [FiniteMeasure μ] [ErgodicSMul G α μ]
    (F : ℕ → Finset G)
    (hF_nonempty : ∀ n, (F n).Nonempty)
    (hF_folner : True)
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ) :
    True := by
  sorry

/-- If a bounded measurable function is invariant under an ergodic action, then
its essential supremum equals its essential infimum. -/
lemma ergodicSMul_essSup_eq_essInf_of_bdd_invariant
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_bdd : ∃ C, ∀ᵐ x ∂μ, ‖f x‖ ≤ C)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    essSup (μ := μ) f = essInf (μ := μ) f := by
  sorry

/-- If an ergodic action preserves a probability measure, then any invariant
random variable has a degenerate distribution. -/
lemma ergodicSMul_invariant_rv_degenerate
    {G Ω α : Type*} [SMul G Ω] [MeasurableSpace Ω]
    [MeasurableSpace α] (μ : Measure Ω)
    [IsProbabilityMeasure μ] [ErgodicSMul G Ω μ]
    {X : Ω → α} (hX_meas : Measurable X)
    (hX_invar : ∀ g : G, X ∘ (fun ω => g • ω) =ᵐ[μ] X) :
    ∃ a : α, ProbabilityTheory.law X μ = ProbabilityTheory.dirac a := by
  sorry

/-- If the law of a random variable is ergodic with respect to a group action
on the state space, then the random variable generates a trivial invariant
σ-algebra. -/
lemma ergodicSMul_law_trivial_invariant_sigma
    {G Ω α : Type*} [SMul G α] [MeasurableSpace Ω] [MeasurableSpace α]
    (μ : Measure Ω) {X : Ω → α}
    (hX_meas : Measurable X)
    (h_erg : ErgodicSMul G α (ProbabilityTheory.law X μ)) :
    True := by
  sorry

/-- For an ergodic action, the only invariant projections in `L^2` onto closed
subspaces are the trivial ones. -/
lemma ergodicSMul_L2_invariant_projection_trivial
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  -- placeholder capturing an operator-algebraic phenomenon
  sorry

/-- If the action is ergodic and an invariant measurable subset has positive
measure, then its orbit under the group covers almost all of the space. -/
lemma ergodicSMul_invariant_set_orbit_conull
    {G α : Type*} [Group G] [MulAction G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, g • s =ᵐ[μ] s)
    (hs_pos : 0 < μ s) :
    μ (⋃ g : G, g • s)ᶜ = 0 := by
  sorry

/-- Ergodicity is preserved under restriction to a conull invariant subset. -/
lemma ergodicSMul_restrict_conull
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s)
    (hs_conull : μ sᶜ = 0) :
    ErgodicSMul G s (μ.restrict s) := by
  sorry

/-- If a measurable map semi-conjugates an ergodic action to another action and
the fibers are almost surely finite, the target action is ergodic. -/
lemma ergodicSMul_of_semiconjugacy_finite_fiber
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) (ν : Measure β)
    [ErgodicSMul G α μ]
    (f : α → β) (hf_meas : Measurable f)
    (hf_semiconj : ∀ g x, f (g • x) = g • f x)
    (hf_push : Measure.map f μ = ν)
    (hf_finite_fiber : ∀ᵐ y ∂ν, (Measure.preimage f {y}).Finite) :
    ErgodicSMul G β ν := by
  sorry

/-- In an ergodic action preserving a probability measure, the empirical averages
of an integrable function along a single orbit converge almost surely to the
space average (Birkhoff-type). -/
lemma ergodicSMul_birkhoff_pointwise
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (F : ℕ → Finset G)
    (hF_nonempty : ∀ n, (F n).Nonempty)
    (hF_folner : True)
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ) :
    True := by
  sorry

/-- If an action is ergodic and mixing, then correlations of square-integrable
functions vanish at infinity. -/
lemma ergodicSMul_mixing_correlations_L2
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (h_mix : True)
    {f g : α → ℝ} (hf : Integrable f μ) (hg : Integrable g μ) :
    True := by
  sorry

/-- For an ergodic action, any invariant integral kernel must be constant. -/
lemma ergodicSMul_invariant_kernel_const
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) [ErgodicSMul G α μ]
    {K : α → Measure β} (hK_meas : Measurable K)
    (hK_invar : ∀ g, (fun x => K (g • x)) =ᵐ[μ] K) :
    True := by
  sorry

/-- In an ergodic action, any invariant Markov operator has a simple eigenvalue 1. -/
lemma ergodicSMul_markov_simple_eigenvalue
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  sorry

/-- If an ergodic action preserves a probability measure and a function has
zero mean and is invariant, then it is almost surely zero. -/
lemma ergodicSMul_zero_mean_invariant_zero_ae
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    (hf_mean_zero : ∫ x, f x ∂μ = 0) :
    f =ᵐ[μ] 0 := by
  sorry

/-- If an ergodic action preserves a probability measure and a function is
centered and invariant, then all its moments vanish. -/
lemma ergodicSMul_invariant_centered_moments_zero
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_int : ∀ n : ℕ, Integrable (fun x => (f x) ^ n) μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    (hf_mean_zero : ∫ x, f x ∂μ = 0) :
    ∀ n : ℕ, ∫ x, (f x) ^ n ∂μ = 0 := by
  sorry

/-- In an ergodic action, if a measurable function is invariant under a nontrivial
finite subgroup, then it is a.e. constant on each orbit. -/
lemma ergodicSMul_invariant_under_finite_subgroup
    {G α : Type*} [Group G] [MulAction G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (H : FiniteSubgroup G)
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ h : (H : Subgroup G), f ∘ (fun x => (h : G) • x) =ᵐ[μ] f) :
    True := by
  sorry

/-- If a group acts isometrically on a metric measure space and the action is
ergodic, then the set of points with almost periodic orbits has full measure or
zero measure. -/
lemma ergodicSMul_almost_periodic_orbits_0_or_1
    {G α : Type*} [Group G] [MulAction G α]
    [MetricSpace α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (h_isom : ∀ g : G, Isometry (fun x : α => g • x)) :
    μ {x | ∀ ε > 0, {g : G | dist x (g • x) < ε}.Infinite} = 0 ∨
    μ {x | ∀ ε > 0, {g : G | dist x (g • x) < ε}.Infinite} = μ univ := by
  sorry

/-- For an ergodic action, the only invariant bounded harmonic functions (for an
associated Markov operator) are constants. -/
lemma ergodicSMul_harmonic_invariant_const
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  sorry

/-- In an ergodic action preserving a probability measure, the empirical
distribution of an orbit converges weakly to the invariant measure for almost
every starting point. -/
lemma ergodicSMul_empirical_distrib_converges
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  sorry

/-- If the action is ergodic and the measure is σ-finite, then for any invariant
measurable set either it is null or its complement is null. -/
lemma ergodicSMul_invariant_measurable_set_null_or_compl_null
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [SigmaFinite μ] [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    μ s = 0 ∨ μ sᶜ = 0 := by
  sorry

/-- If µ is invariant and ergodic and ν is equivalent to µ, then ν is also
invariant and ergodic. -/
lemma ergodicSMul_of_invariant_equiv_measure
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ ν : Measure α) [ErgodicSMul G α μ] [SMulInvariantMeasure G α μ]
    (h_equiv : μ ≪≫ ν)
    (h_inv : ∀ g : G, Measure.map (fun x => g • x) ν = ν) :
    ErgodicSMul G α ν := by
  sorry

/-- If an action is ergodic for all absolutely continuous measures with respect
to a fixed σ-finite measure, then it is ergodic for the σ-finite measure. -/
lemma ergodicSMul_of_all_ac_measures
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [SigmaFinite μ] [SMulInvariantMeasure G α μ]
    (h_ac : ∀ ν : Measure α, ν ≪ μ → ErgodicSMul G α ν) :
    ErgodicSMul G α μ := by
  sorry

/-- If a sequence of invariant probability measures converges weakly to µ and
the action is ergodic w.r.t. each measure, then the action is ergodic w.r.t. µ. -/
lemma ergodicSMul_of_weak_limit
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) (μn : ℕ → Measure α)
    [IsProbabilityMeasure μ] [SMulInvariantMeasure G α μ]
    (hμn_prob : ∀ n, IsProbabilityMeasure (μn n))
    (hμn_inv : ∀ n, SMulInvariantMeasure G α (μn n))
    (hμn_erg : ∀ n, ErgodicSMul G α (μn n))
    (h_weak : Tendsto (fun n => μn n) atTop (𝓝 μ)) :
    ErgodicSMul G α μ := by
  sorry

/-- If the action is ergodic for a probability measure and T is a measure-preserving
transformation commuting with the action, then T is ergodic as well. -/
lemma ergodic_of_measurePreserving_commuting_with_ergodicSMul
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {T : α → α} (hT_meas : Measurable T)
    (hT_pres : MeasurePreserving T μ μ)
    (hT_comm : ∀ g x, T (g • x) = g • T x) :
    Ergodic T μ := by
  sorry

/-- If a measure-preserving transformation is ergodic and commutes with a
group action that preserves the measure, then the group action is ergodic iff
the transformation is. -/
lemma ergodicSMul_iff_ergodic_of_commuting
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    {T : α → α} (hT_meas : Measurable T)
    (hT_pres : MeasurePreserving T μ μ)
    (hT_comm : ∀ g x, T (g • x) = g • T x)
    [SMulInvariantMeasure G α μ] :
    ErgodicSMul G α μ ↔ Ergodic T μ := by
  sorry

/-- If an action is ergodic for a probability measure, then any invariant subset
of positive measure has almost every point generic for the action restricted to
that subset. -/
lemma ergodicSMul_generic_points_in_invariant_subset
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, g • s =ᵐ[μ] s)
    (hs_pos : μ s > 0) :
    True := by
  sorry