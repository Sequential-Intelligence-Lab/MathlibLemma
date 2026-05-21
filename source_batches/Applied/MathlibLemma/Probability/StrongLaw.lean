-/

/-! #### Measure / probability / truncation / integrability -/

lemma truncation_subset_preimage_Ioc {α} (f : α → ℝ) (A : ℝ) :
    {x | truncation f A x ≠ 0} ⊆ f ⁻¹' Set.Ioc (-A) A := by
  sorry

lemma truncation_eq_self_ae_of_bound {α} {m : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (A : ℝ) (hA : 0 < A) :
    (∀ᵐ x ∂μ, |f x| ≤ A) →
    (truncation f A =ᵐ[μ] f) := by
  sorry

lemma truncation_mono_in_A {α} (f : α → ℝ) :
    MonoidHomClass (fun A : ℝ => α → ℝ) (fun A => truncation f A) := by
  -- placeholder structure-level lemma; might be refined in an actual development
  sorry

lemma truncation_le_self_abs {α} (f : α → ℝ) (A : ℝ) :
    (fun x => |truncation f A x|) ≤ fun x => |f x| := by
  ext x
  exact le_of_eq (by simp [abs_truncation_le_abs_self])

lemma integral_truncation_monotone_in_A {α} [MeasurableSpace α] {μ : Measure α}
    (f : α → ℝ) (hf : 0 ≤ f) :
    Monotone fun A : ℝ => ∫ x, truncation f A x ∂μ := by
  sorry

lemma integral_truncation_tendsto_integral_atTop_nonneg {α} [MeasurableSpace α]
    {μ : Measure α} (f : α → ℝ)
    (h_int : Integrable f μ) (h_nonneg : 0 ≤ f) :
    Tendsto (fun A : ℝ => ∫ x, truncation f A x ∂μ) atTop (𝓝 (∫ x, f x ∂μ)) := by
  sorry

lemma integral_truncation_indicator_eq_integral_inter_Ioc
    {α} [MeasurableSpace α] {μ : Measure α} (f : α → ℝ) (A : ℝ) :
    ∫ x, truncation f A x ∂μ =
      ∫ x in {x | f x ∈ Set.Ioc (-A) A}, f x ∂μ := by
  sorry

lemma truncation_comp {α β} (f : α → β) (g : β → ℝ) (A : ℝ) :
    truncation (g ∘ f) A = truncation g A ∘ f := by
  ext x
  simp [truncation, Function.comp]

lemma truncation_bound_integral_sq {α} [MeasurableSpace α] {μ : Measure α}
    (f : α → ℝ) (hf : AEStronglyMeasurable f μ) (A : ℝ) :
    ∫ x, (truncation f A x)^2 ∂μ ≤ A^2 * μ Set.univ := by
  sorry

lemma memLp_truncation_mono {α} [MeasurableSpace α] {μ : Measure α} (f : α → ℝ)
    {p : ℝ≥0∞} (A B : ℝ) (hf : MemLp f p μ) (hAB : |A| ≤ |B|) :
    MemLp (truncation f A) p μ → MemLp (truncation f B) p μ := by
  sorry

lemma truncation_Lp_stronglyMeasurable {α} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℝ} {A : ℝ} (hf : MemLp f p μ) :
    AEStronglyMeasurable (truncation f A) μ := by
  sorry

lemma identDistrib_truncation_pow {α β} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} (f : α → ℝ) (g : β → ℝ) (A : ℝ) (k : ℕ)
    (h : IdentDistrib f g μ ν) :
    IdentDistrib (fun x => (truncation f A x)^k) (fun y => (truncation g A y)^k) μ ν := by
  sorry

lemma indepFun_truncation {α Ω} [MeasurableSpace Ω] {μ : Measure Ω}
    (X Y : Ω → ℝ) (A B : ℝ)
    (h : IndepFun X Y μ) :
    IndepFun (truncation X A) (truncation Y B) μ := by
  sorry

lemma variance_truncation_le_variance {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : Ω → ℝ) (A : ℝ) :
    Var[truncation X A] ≤ Var[X] := by
  sorry

lemma ae_eq_of_truncation_eq_truncation {α} [MeasurableSpace α] {μ : Measure α}
    {f g : α → ℝ} (hf : Integrable f μ) (hg : Integrable g μ)
    (h : ∀ A > (0 : ℝ), truncation f A =ᵐ[μ] truncation g A) :
    f =ᵐ[μ] g := by
  sorry

lemma truncation_indicator_eq_truncation {α} (s : Set α) (f : α → ℝ) (A : ℝ) :
    truncation (s.indicator f) A =
      fun x => if x ∈ s then truncation f A x else 0 := by
  sorry

lemma tendsto_integral_truncation_norm
    {α} [MeasurableSpace α] {μ : Measure α} (f : α → ℝ)
    (hf : Integrable f μ) :
    Tendsto (fun A : ℝ => ∫ x, ‖truncation f A x‖ ∂μ) atTop (𝓝 (∫ x, ‖f x‖ ∂μ)) := by
  sorry

lemma integrable_truncation_sup {α} [MeasurableSpace α] {μ : Measure α}
    (f : α → ℝ) (hf : Integrable f μ) (A B : ℝ) :
    Integrable (fun x => truncation f (max A B) x) μ := by
  sorry

/-! #### Probability / independence / identDistrib combinators -/

lemma IdentDistrib.comp_ae_eq {α β γ} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {ν : Measure β} {f : α → γ} {g : β → γ}
    (h : IdentDistrib f g μ ν) {φ : γ → ℝ} (hφ : Measurable φ) :
    IdentDistrib (φ ∘ f) (φ ∘ g) μ ν := by
  simpa using h.comp hφ

lemma IdentDistrib.integral_sq {α β} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} {f : α → ℝ} {g : β → ℝ}
    (h : IdentDistrib f g μ ν)
    (hf : Integrable (fun x => (f x)^2) μ) :
    ∫ x, (f x)^2 ∂μ = ∫ y, (g y)^2 ∂ν := by
  sorry

lemma IndepFun.comp_left {α β γ} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {X Y : α → β} {φ : β → γ}
    (hXY : IndepFun X Y μ) (hφ : Measurable φ) :
    IndepFun (φ ∘ X) Y μ := by
  sorry

lemma IndepFun.comp_right {α β γ} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {X Y : α → β} {φ : β → γ}
    (hXY : IndepFun X Y μ) (hφ : Measurable φ) :
    IndepFun X (φ ∘ Y) μ := by
  sorry

lemma Pairwise_indepFun_truncation {Ω} [MeasurableSpace Ω] {μ : Measure Ω}
    (X : ℕ → Ω → ℝ) (A : ℕ → ℝ)
    (hindep : Pairwise ((· ⟂ᵢ[μ] ·) on X)) :
    Pairwise ((· ⟂ᵢ[μ] ·) on fun n ω => truncation (X n) (A n) ω) := by
  sorry

lemma IdentDistrib.comp_norm
    {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [NormedAddCommGroup E] [MeasurableSpace E]
    {μ : Measure α} {ν : Measure β} {X : α → E} {Y : β → E}
    (h : IdentDistrib X Y μ ν) :
    IdentDistrib (fun x => ‖X x‖) (fun y => ‖Y y‖) μ ν := by
  sorry

lemma IndepFun.norm {Ω E} [MeasureSpace Ω] [NormedAddCommGroup E]
    {X Y : Ω → E} (h : IndepFun X Y) :
    IndepFun (fun ω => ‖X ω‖) (fun ω => ‖Y ω‖) := by
  sorry

lemma IndepFun.add_const_left {Ω E} [MeasureSpace Ω]
    [AddCommGroup E] [MeasurableSpace E]
    {X Y : Ω → E} (h : IndepFun X Y) (c : E) :
    IndepFun (fun ω => X ω + c) Y := by
  sorry

lemma IndepFun.add_const_right {Ω E} [MeasureSpace Ω]
    [AddCommGroup E] [MeasurableSpace E]
    {X Y : Ω → E} (h : IndepFun X Y) (c : E) :
    IndepFun X (fun ω => Y ω + c) := by
  sorry

lemma IdentDistrib_add_const
    {α β E} [MeasurableSpace α] [MeasurableSpace β] [AddCommGroup E] [MeasurableSpace E]
    {μ : Measure α} {ν : Measure β} {X : α → E} {Y : β → E}
    (h : IdentDistrib X Y μ ν) (c : E) :
    IdentDistrib (fun x => X x + c) (fun y => Y y + c) μ ν := by
  sorry

lemma IdentDistrib.sub_const
    {α β E} [MeasurableSpace α] [MeasurableSpace β] [AddCommGroup E] [MeasurableSpace E]
    {μ : Measure α} {ν : Measure β} {X : α → E} {Y : β → E}
    (h : IdentDistrib X Y μ ν) (c : E) :
    IdentDistrib (fun x => X x - c) (fun y => Y y - c) μ ν := by
  sorry

lemma IdentDistrib.neg
    {α β E} [MeasurableSpace α] [MeasurableSpace β] [AddGroup E] [MeasurableSpace E]
    {μ : Measure α} {ν : Measure β} {X : α → E} {Y : β → E}
    (h : IdentDistrib X Y μ ν) :
    IdentDistrib (fun x => -X x) (fun y => -Y y) μ ν := by
  sorry

lemma IdentDistrib.smul
    {α β 𝕜 E} [MeasurableSpace α] [MeasurableSpace β]
    [MeasurableSpace E] [NormedRing 𝕜] [SMul 𝕜 E]
    {μ : Measure α} {ν : Measure β}
    {X : α → E} {Y : β → E} (c : 𝕜)
    (h : IdentDistrib X Y μ ν) :
    IdentDistrib (fun x => c • X x) (fun y => c • Y y) μ ν := by
  sorry

/-! #### Martingale-like / sum / variance / second moments -/

lemma variance_sum_pairwise_indep
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (n : ℕ)
    (hindep : Pairwise (IndepFun on X))
    (hvar : ∀ i, Var[X i] < ∞)
    (hLp : ∀ i, MemLp (X i) 2) :
    Var[fun ω => ∑ i ∈ Finset.range n, X i ω]
      = ∑ i ∈ Finset.range n, Var[X i] := by
  sorry

lemma variance_scaling {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : Ω → ℝ) (c : ℝ) :
    Var[fun ω => c * X ω] = (c^2) * Var[X] := by
  sorry

lemma variance_add_indep
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X Y : Ω → ℝ) (h : IndepFun X Y) :
    Var[fun ω => X ω + Y ω] = Var[X] + Var[Y] := by
  sorry

lemma variance_sum_Icc_indep
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (a b : ℕ)
    (h : Pairwise (IndepFun on X)) :
    Var[fun ω => ∑ i in Finset.Icc a b, X i ω]
      = ∑ i in Finset.Icc a b, Var[X i] := by
  sorry

lemma variance_truncation_tendsto_variance
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : Ω → ℝ) (h2 : Integrable (fun ω => (X ω)^2)) :
    Tendsto (fun A : ℝ => Var[truncation X A]) atTop (𝓝 (Var[X])) := by
  sorry

lemma sum_variance_bound_L2
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    {X : ℕ → Ω → ℝ} (hLp : ∀ i, MemLp (X i) 2)
    (hindep : Pairwise (IndepFun on X)) :
    ∀ N, ∑ n ∈ Finset.range N, Var[X n] ≤
      ∫ ω, (∑ n ∈ Finset.range N, (X n ω)^2) ∂ℙ := by
  sorry

/-! #### Strong law variants / special cases -/

lemma strong_law_ae_real_nonneg
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (hint : Integrable (X 0))
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0))
    (hnonneg : ∀ i ω, 0 ≤ X i ω) :
    ∀ᵐ ω, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop (𝓝 (𝔼[X 0])) := by
  sorry

lemma strong_law_ae_real_iid
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (hint : Integrable (X 0))
    (hindep : IndepFunSeq X)
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    ∀ᵐ ω, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop (𝓝 (𝔼[X 0])) := by
  sorry

lemma strong_law_ae_vector_iid
    {Ω E} [MeasureSpace Ω]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (X : ℕ → Ω → E) (hint : Integrable (X 0))
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    ∀ᵐ ω, Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ • ∑ i ∈ Finset.range n, X i ω) atTop (𝓝 (𝔼[X 0])) := by
  sorry

lemma strong_law_ae_L1
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (X : ℕ → Ω → E) (hLp : MemLp (X 0) 1)
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    ∀ᵐ ω, Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ • ∑ i ∈ Finset.range n, X i ω) atTop (𝓝 (𝔼[X 0])) := by
  sorry

lemma strong_law_Lp_norm
    {Ω} [MeasureSpace Ω]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : ℕ → Ω → E) (hℒp : MemLp (X 0) p)
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    Tendsto (fun n => ‖∫ ω, (n : ℝ)⁻¹ • (∑ i ∈ Finset.range n, X i ω) ∂ℙ - 𝔼[X 0]‖) atTop (𝓝 0) := by
  sorry

lemma strong_law_Lp_zero_mean
    {Ω} [MeasureSpace Ω]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : ℕ → Ω → E) (hmean : 𝔼[X 0] = (0 : E))
    (hℒp : MemLp (X 0) p)
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    Tendsto (fun n => eLpNorm (fun ω => (n : ℝ)⁻¹ • (∑ i ∈ Finset.range n, X i ω)) p) atTop (𝓝 0) := by
  sorry

/-! #### Asymptotics / sequences / Cesàro -/

lemma isLittleO_ceil_pow {c : ℝ} (hc : 1 < c) :
    (fun n : ℕ => (⌈c^n⌉₊ : ℝ) - c^n) =o[atTop] fun n : ℕ => c^n := by
  sorry

lemma tendsto_sum_range_div_n_of_tendsto_zero
    {α} [NormedAddCommGroup α] {u : ℕ → α}
    (h : Tendsto u atTop (𝓝 0)) :
    Tendsto (fun n : ℕ => (∑ k ∈ Finset.range n, u k) / (n : ℝ)) atTop (𝓝 0) := by
  sorry

lemma isLittleO_sum_range_of_summable
    {α} [NormedAddCommGroup α] (u : ℕ → α)
    (hs : Summable u) :
    (fun n : ℕ => ∑ k ∈ Finset.range n, u k) =o[atTop] fun n : ℕ => (n : ℝ) := by
  sorry

lemma isLittleO_sum_range_of_abs_summable
    (u : ℕ → ℝ) (hs : Summable fun n => |u n|) :
    (fun n : ℕ => ∑ k ∈ Finset.range n, u k) =o[atTop] fun n : ℕ => (n : ℝ) := by
  sorry

lemma tendsto_div_of_monotone_sublinear
    (f : ℕ → ℝ) (hmono : Monotone f)
    (hsub : (fun n => f n - n) =o[atTop] fun n : ℕ => (n : ℝ)) :
    Tendsto (fun n : ℕ => f n / n) atTop (𝓝 1) := by
  sorry

lemma monotone_sum_of_nonneg {α} [LinearOrder α] [OrderBot α]
    (u : ℕ → α) (h : ∀ n, 0 ≤ u n) :
    Monotone (fun n : ℕ => ∑ k ∈ Finset.range n, u k) := by
  sorry

lemma tendsto_floor_pow_div_pow {c : ℝ} (hc : 1 < c) :
    Tendsto (fun n : ℕ => (⌊c^n⌋₊ : ℝ) / c^n) atTop (𝓝 1) := by
  sorry

lemma tendsto_floor_pow_inv_mul {c : ℝ} (hc : 1 < c) :
    Tendsto (fun n : ℕ => (⌊c^n⌋₊ : ℝ)⁻¹ * c^n) atTop (𝓝 1) := by
  sorry

lemma tendsto_sum_truncation_div_n
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (hint : Integrable (X 0))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    Tendsto (fun n : ℕ =>
      ∫ ω, (∑ i ∈ Finset.range n, truncation (X i) i ω) / n ∂ℙ) atTop (𝓝 𝔼[X 0]) := by
  sorry

/-! #### Miscellaneous measure-theoretic lemmas -/

lemma map_truncation_eq_restrict_Ioc
    {Ω} [MeasureSpace Ω] (X : Ω → ℝ) :
    Measure.map (truncation X 1) ℙ =
      (Measure.map X ℙ) ⟂ Set.Ioc (-1 : ℝ) 1 := by
  sorry

lemma ae_stronglyMeasurable_iff_of_isProbability
    {Ω E} [MeasureSpace Ω] [NormedAddCommGroup E]
    [MeasurableSpace E] [BorelSpace E]
    (X : Ω → E) :
    AEStronglyMeasurable X ℙ ↔
      ∃ f : Ω → E, StronglyMeasurable f ∧ X =ᵐ[ℙ] f := by
  sorry

lemma identDistrib_of_integrals_eq
    {α β} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β}
    {X : α → ℝ} {Y : β → ℝ}
    (h1 : ∀ s, MeasurableSet s → μ (X ⁻¹' s) = ν (Y ⁻¹' s)) :
    IdentDistrib X Y μ ν := by
  sorry

lemma independence_of_sigmaAlgebras_of_indepFun
    {Ω} [MeasureSpace Ω] (X : ℕ → Ω → ℝ) :
    Pairwise fun i j => i ≠ j →
      MeasureTheory.Indep (MeasureTheory.sigma (X i))
                          (MeasureTheory.sigma (X j)) := by
  sorry

lemma memLp_sum_range_of_pairwise_indep_L2
    {Ω} [MeasureSpace Ω]
    {X : ℕ → Ω → ℝ} (hLp : ∀ i, MemLp (X i) 2)
    (hindep : Pairwise (IndepFun on X))
    (N : ℕ) :
    MemLp (fun ω => ∑ i ∈ Finset.range N, X i ω) 2 := by
  sorry

/-! #### More Lᵖ / UniformIntegrable lemmas -/

lemma memLp_average (p : ℝ≥0∞) {Ω} [MeasureSpace Ω]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E]
    (X : ℕ → Ω → E) (h0 : MemLp (X 0) p) (N : ℕ) :
    MemLp (fun ω => (N : ℝ)⁻¹ • (∑ i ∈ Finset.range N, X i ω)) p := by
  sorry

lemma uniformIntegrable_of_identDistrib_family
    {Ω} [MeasureSpace Ω] {E} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : ℕ → Ω → E) (h0 : MemLp (X 0) p)
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    MeasureTheory.UniformIntegrable (fun n => X n) p μ := by
  sorry

lemma uniformIntegrable_of_pairwiseIdentDistrib
    {Ω} [MeasureSpace Ω] {E} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    (X : ℕ → Ω → E)
    (hp : 1 ≤ (1 : ℝ≥0∞)) :
    (∀ i j, IdentDistrib (X i) (X j)) →
    (∃ p, 1 ≤ p ∧ p ≠ ∞ ∧ MemLp (X 0) p ∧
      MeasureTheory.UniformIntegrable X p μ) := by
  sorry

lemma tendsto_inMeasure_iff_tendsto_ae
    {Ω} [MeasureSpace Ω] {E} [MeasurableSpace E] [TopologicalSpace E]
    [SecondCountableTopology E]
    (X : ℕ → Ω → E) (Y : Ω → E) :
    (Tendsto (fun n => X n) atTop (MeasureTheory.inMeasure μ Y) ↔
      ∀ᵐ ω ∂μ, Tendsto (fun n => X n ω) atTop (𝓝 (Y ω))) := by
  sorry

/-! #### Extra: simple function approximation lemmas -/

lemma simpleFunc_nearestPt_L1_converges
    {Ω E} [MeasureSpace Ω]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (X : Ω → E) (hX : Integrable X) :
    ∃ (φ : ℕ → MeasureTheory.SimpleFunc Ω E),
      (∀ n, (φ n).Integrable) ∧
      Tendsto (fun n => ∫ ω, ‖X ω - φ n ω‖ ∂μ) atTop (𝓝 0) := by
  sorry

lemma simpleFunc_nearestPt_Lp_converges
    {Ω E} [MeasureSpace Ω]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : Ω → E) (hX : MemLp X p) :
    ∃ (φ : ℕ → MeasureTheory.SimpleFunc Ω E),
      (∀ n, MemLp (φ n) p) ∧
      Tendsto (fun n => eLpNorm (fun ω => X ω - φ n ω) p μ) atTop (𝓝 0) := by
  sorry

/-! #### Auxiliary inequalities and estimates for floors / powers -/

lemma sum_Ioo_inv_pow_le {c : ℝ} (hc : 1 < c) :
    ∃ C > 0, ∀ N, ∑ k ∈ Finset.Ioo N (2*N), (1 / (c^k)^2 : ℝ) ≤ C / (N^2) := by
  sorry

lemma sum_range_inv_pow_sq_le
    {c : ℝ} (hc : 1 < c) :
    ∃ C > 0, ∀ n, ∑ k ∈ Finset.range n, (1 / (c^k)^2 : ℝ) ≤ C := by
  sorry

lemma nat_floor_pow_le_self {c : ℝ} (hc : 1 ≤ c) (n : ℕ) :
    (⌊c^n⌋₊ : ℝ) ≤ c^n := by
  sorry

lemma nat_floor_pow_pos {c : ℝ} (hc : 1 < c) (n : ℕ) :
    0 < ⌊c^n⌋₊ := by
  sorry

lemma nat_floor_pow_succ_ge {c : ℝ} (hc : 1 < c) (n : ℕ) :
    (⌊c^(n+1)⌋₊ : ℝ) ≥ c * ⌊c^n⌋₊ - 1 := by
  sorry
```