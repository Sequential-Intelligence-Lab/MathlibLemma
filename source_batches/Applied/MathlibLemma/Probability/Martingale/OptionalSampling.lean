import Mathlib

-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

----------------------------------------------------------------
-- 1. Basic properties and constructions of stopping times
----------------------------------------------------------------

lemma IsStoppingTime.comp_measurable
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι} {g : Ω → Ω}
    (hτ : IsStoppingTime ℱ τ) (hg : Measurable g)
    (hcomp : ∀ ω, τ (g ω) = τ ω) :
    IsStoppingTime ℱ (τ ∘ g) := by
  sorry

lemma IsStoppingTime.subtype_mk
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι} {s : Set Ω}
    (hτ : IsStoppingTime ℱ τ) :
    IsStoppingTime (ℱ.comap (Subtype.val : s → Ω)) (fun x : s => τ x) := by
  sorry

lemma IsStoppingTime.map_emb
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    {p : Ω → Prop} (hp : MeasurableSet {ω | p ω}) :
    IsStoppingTime ℱ (fun ω => if p ω then τ ω else ⊤) := by
  sorry

lemma IsStoppingTime.sInf
    [CompleteLattice ι] {ℱ : Filtration ι m} (S : Set (Ω → WithTop ι))
    (hS : ∀ τ ∈ S, IsStoppingTime ℱ τ) :
    IsStoppingTime ℱ (fun ω => sInf (fun τ => if h : τ ∈ S then τ ω else ⊤)) := by
  sorry

lemma IsStoppingTime.sSup
    [CompleteLattice ι] {ℱ : Filtration ι m} (S : Set (Ω → WithTop ι))
    (hS : ∀ τ ∈ S, IsStoppingTime ℱ τ) :
    IsStoppingTime ℱ (fun ω => sSup (fun τ => if h : τ ∈ S then τ ω else ⊥)) := by
  sorry

lemma IsStoppingTime.measurableSet_lt_stopping_time
    [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
    {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    MeasurableSet {ω | τ ω < σ ω} := by
  sorry

lemma IsStoppingTime.measurableSet_ge_stopping_time
    [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
    {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    MeasurableSet {ω | τ ω ≥ σ ω} := by
  sorry

lemma IsStoppingTime.measurable_measurableSpace
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    Measurable[ℱ ≤ τ] τ := by
  sorry

lemma IsStoppingTime.measurable_of_le_filtration
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    {i : ι} (hi : (i : WithTop ι) ≤ ⊤) :
    Measurable[ℱ i] τ := by
  sorry

lemma IsStoppingTime.comp_withTop_coe
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → ι}
    (hτ : IsStoppingTime ℱ (fun ω => (τ ω : WithTop ι))) :
    IsStoppingTime ℱ (fun ω => (τ ω : WithTop ι)) := by
  sorry

lemma IsStoppingTime.succ
    [LinearOrder ι] [SuccOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    IsStoppingTime ℱ (fun ω => Option.elim (τ ω) ⊤ fun t => t.succ) := by
  sorry

lemma IsStoppingTime.indicator_const
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) {A : Set Ω} (hA : MeasurableSet A) {c : WithTop ι} :
    IsStoppingTime ℱ (fun ω => if ω ∈ A then τ ω else c) := by
  sorry

lemma IsStoppingTime.measurableSpace_le_iff_le
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    τ.measurableSpace_le ≤ σ.measurableSpace_le ↔
      ∀ ω, τ ω ≤ σ ω := by
  sorry

lemma IsStoppingTime.measurableSpace_le_anti_mono
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) (h : σ ≤ τ) :
    τ.measurableSpace_le ≤ σ.measurableSpace_le := by
  sorry

lemma IsStoppingTime.eq_of_le_of_measurableSpace_le
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (h1 : τ ≤ σ) (h2 : σ.measurableSpace_le ≤ τ.measurableSpace_le) :
    τ = σ := by
  sorry

lemma IsStoppingTime.min_le_left
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    fun ω => min (τ ω) (σ ω) ≤ τ := by
  sorry

lemma IsStoppingTime.min_le_right
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    fun ω => min (τ ω) (σ ω) ≤ σ := by
  sorry

lemma IsStoppingTime.le_max_left
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    τ ≤ fun ω => max (τ ω) (σ ω) := by
  sorry

lemma IsStoppingTime.le_max_right
    [LinearOrder ι] {ℱ : Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    σ ≤ fun ω => max (τ ω) (σ ω) := by
  sorry

----------------------------------------------------------------
-- 2. Stopped value and martingale structure
----------------------------------------------------------------

open MeasureTheory

variable [MeasurableSpace Ω]

lemma stoppedValue_eq_zero_of_le
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (h_le : ∀ ω, τ ω ≤ ⊥) :
    stoppedValue f τ = 0 := by
  sorry

lemma stoppedValue_const (c : ι → Ω → E) (τ : Ω → WithTop ι)
    (hc : ∀ i ω, c i ω = c 0 ω) :
    stoppedValue c τ = fun ω => c 0 ω := by
  sorry

lemma stoppedValue_add
    [LinearOrder ι] {ℱ : Filtration ι m} {f g : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    stoppedValue (fun n ω => f n ω + g n ω) τ
      = fun ω => stoppedValue f τ ω + stoppedValue g τ ω := by
  sorry

lemma stoppedValue_sub
    [LinearOrder ι] {ℱ : Filtration ι m} {f g : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    stoppedValue (fun n ω => f n ω - g n ω) τ
      = fun ω => stoppedValue f τ ω - stoppedValue g τ ω := by
  sorry

lemma stoppedValue_smul
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι} (c : ℝ)
    (hτ : IsStoppingTime ℱ τ) :
    stoppedValue (fun n ω => c • f n ω) τ
      = fun ω => c • stoppedValue f τ ω := by
  sorry

lemma stoppedValue_neg
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    stoppedValue (fun n ω => - f n ω) τ
      = fun ω => - stoppedValue f τ ω := by
  sorry

lemma stoppedValue_mono
    [LinearOrder ι] {ℱ : Filtration ι m} {f g : ι → Ω → ℝ} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ)
    (hfg : ∀ n ω, f n ω ≤ g n ω) :
    ∀ ω, stoppedValue f τ ω ≤ stoppedValue g τ ω := by
  sorry

lemma stoppedValue_const_index
    [LinearOrder ι] [OrderBot ι] {f : ι → Ω → E} (hf : ∀ n ω, f n ω = f ⊥ ω)
    {τ : Ω → WithTop ι} :
    stoppedValue f τ = fun ω => f ⊥ ω := by
  sorry

lemma stoppedValue_stopping_time_le
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (h : σ ≤ τ) :
    stoppedValue f σ = stoppedValue f τ ∘ id := by
  sorry

lemma stoppedValue_comp_min
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ) :
    stoppedValue f (fun ω => min (τ ω) (σ ω))
      = fun ω => stoppedValue f τ ω + (stoppedValue f σ ω - stoppedValue f (fun _ => ⊤) ω) := by
  sorry

lemma stoppedValue_iterate
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (k : ℕ) :
    stoppedValue f (fun ω => (τ ω + k : WithTop ι))
      = fun ω => f (τ ω + k).get? ω := by
  sorry

lemma stoppedValue_filtration_adapted
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hf : Adapted ℱ f) :
    AEStronglyMeasurable[τ.measurableSpace] (stoppedValue f τ) μ := by
  sorry

lemma stoppedValue_bounded_integrable
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hf : ∀ n, Integrable (f n) μ) (hτ : IsStoppingTime ℱ τ)
    (hbounded : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry

lemma stoppedValue_ae_eq_of_le
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (hle : σ ≤ τ) (h_bdd : ∃ N, ∀ ω, τ ω ≤ N)
    (h : ∀ n, n ≤ Classical.choose h_bdd → f n =ᵐ[μ] 0) :
    stoppedValue f σ =ᵐ[μ] 0 := by
  sorry

lemma stoppedValue_independent
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hf : ∀ n, Indep (ℱ n) m)
    (hconst : ∀ n, ∀ᵐ ω ∂μ, f n ω = f 0 ω) :
    ∀ᵐ ω ∂μ, stoppedValue f τ ω = f 0 ω := by
  sorry

----------------------------------------------------------------
-- 3. Conditional expectation and stopping times
----------------------------------------------------------------

open scoped ENNReal

lemma condexp_stopping_time_of_const
    [LinearOrder ι] {ℱ : Filtration ι m} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (c : E) :
    μ[(fun _ => c) | hτ.measurableSpace] =ᵐ[μ] fun _ => c := by
  sorry

lemma condexp_stoppedValue_eq_self_of_integrable
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hf : ∀ n, Integrable (f n) μ)
    (hadapted : Adapted ℱ f)
    (hbounded : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ | hτ.measurableSpace] =ᵐ[μ] stoppedValue f τ := by
  sorry

lemma condexp_stoppedValue_eq_condexp_terminal
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n)
    (hmg : Martingale f ℱ μ) :
    μ[stoppedValue f τ | hτ.measurableSpace] =ᵐ[μ] μ[f n | hτ.measurableSpace] := by
  sorry

lemma condexp_stoppedValue_le_condexp_terminal
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n)
    (hsubmg : Submartingale f ℱ μ) :
    μ[stoppedValue f τ | hτ.measurableSpace]
      ≤ᵐ[μ] μ[f n | hτ.measurableSpace] := by
  sorry

lemma condexp_stoppedValue_ge_condexp_terminal_super
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n)
    (hsubmg : Supermartingale f ℱ μ) :
    μ[stoppedValue f τ | hτ.measurableSpace]
      ≥ᵐ[μ] μ[f n | hτ.measurableSpace] := by
  sorry

lemma condexp_stoppedValue_add_stopping_time
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (hmg : Martingale f ℱ μ) (hbounded : ∃ N, ∀ ω, τ ω ≤ N ∧ σ ω ≤ N) :
    μ[stoppedValue f (fun ω => τ ω + σ ω) | hτ.measurableSpace]
      =ᵐ[μ] μ[stoppedValue f τ | hτ.measurableSpace] := by
  sorry

lemma condexp_stoppedValue_comp
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (g : E → F) (hg : Continuous g) :
    μ[g ∘ stoppedValue f τ | hτ.measurableSpace]
      =ᵐ[μ] g ∘ μ[stoppedValue f τ | hτ.measurableSpace] := by
  sorry

lemma condexp_stoppedValue_indicator
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    {A : Set Ω} (hA : MeasurableSet A) :
    μ[(A.indicator (stoppedValue f τ)) | hτ.measurableSpace]
      =ᵐ[μ] A.indicator (μ[stoppedValue f τ | hτ.measurableSpace]) := by
  sorry

lemma condexp_stoppedValue_measurableSpace_le
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    {m' : MeasurableSpace Ω} (hle : m' ≤ hτ.measurableSpace) :
    μ[stoppedValue f τ | m'] =ᵐ[μ] μ[stoppedValue f τ | hτ.measurableSpace] := by
  sorry

lemma condexp_stoppedValue_union_stopping
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (hmg : Martingale f ℱ μ) (hbounded : ∃ N, ∀ ω, τ ω ≤ N ∧ σ ω ≤ N) :
    μ[stoppedValue f (fun ω => max (τ ω) (σ ω)) | (hτ.min hσ).measurableSpace]
      =ᵐ[μ] μ[stoppedValue f τ | (hτ.min hσ).measurableSpace] := by
  sorry

lemma condexp_stoppedValue_monotone_stopping
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hmg : Submartingale f ℱ μ)
    {τ₁ τ₂ : Ω → WithTop ι} (hτ₁ : IsStoppingTime ℱ τ₁) (hτ₂ : IsStoppingTime ℱ τ₂)
    (hle : τ₁ ≤ τ₂) (hbounded : ∃ N, ∀ ω, τ₂ ω ≤ N) :
    μ[stoppedValue f τ₁ | hτ₁.measurableSpace]
      ≤ᵐ[μ] μ[stoppedValue f τ₂ | hτ₂.measurableSpace] := by
  sorry

----------------------------------------------------------------
-- 4. Optional sampling and variants
----------------------------------------------------------------

lemma stoppedValue_min_eq_condexp_submartingale
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hsubmg : Submartingale f ℱ μ)
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hσ : IsStoppingTime ℱ σ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n ∧ σ ω ≤ n) :
    μ[stoppedValue f (fun ω => min (τ ω) (σ ω)) | hσ.measurableSpace]
      ≤ᵐ[μ] μ[stoppedValue f τ | hσ.measurableSpace] := by
  sorry

lemma stoppedValue_max_eq_condexp_supermartingale
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hsuper : Supermartingale f ℱ μ)
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hσ : IsStoppingTime ℱ σ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n ∧ σ ω ≤ n) :
    μ[stoppedValue f (fun ω => max (τ ω) (σ ω)) | hσ.measurableSpace]
      ≥ᵐ[μ] μ[stoppedValue f τ | hσ.measurableSpace] := by
  sorry

lemma stoppedValue_equal_expectation_martingale
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hmg : Martingale f ℱ μ) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n) :
    ∫ ω, stoppedValue f τ ω ∂μ = ∫ ω, f n ω ∂μ := by
  sorry

lemma stoppedValue_equal_expectation_submartingale_le
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hsubmg : Submartingale f ℱ μ) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n) :
    ∫ ω, f 0 ω ∂μ ≤ ∫ ω, stoppedValue f τ ω ∂μ := by
  sorry

lemma stoppedValue_equal_expectation_supermartingale_ge
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hsuper : Supermartingale f ℱ μ) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n) :
    ∫ ω, f 0 ω ∂μ ≥ ∫ ω, stoppedValue f τ ω ∂μ := by
  sorry

lemma stoppedValue_uniformIntegrable_martingale
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hmg : Martingale f ℱ μ)
    (hUI : UniformIntegrable (fun n => f n) μ)
    (τ : Ω → WithTop ι) (hτ : IsStoppingTime ℱ τ) :
    UniformIntegrable (fun N : ι => stoppedValue f (fun ω => min (τ ω) N)) μ := by
  sorry

lemma stoppedValue_expectation_lim
    [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] {ℱ : Filtration ι m}
    {f : ι → Ω → ℝ} (hmg : Martingale f ℱ μ)
    {τn : ℕ → Ω → WithTop ι} (hτn : ∀ n, IsStoppingTime ℱ (τn n))
    (hmono : ∀ n ω, τn n ω ≤ τn (n+1) ω)
    (hlimit : ∀ ω, (⨆ n, τn n ω) < ⊤) :
    Tendsto (fun n => ∫ ω, stoppedValue f (τn n) ω ∂μ)
      atTop
      (𝓝 (∫ ω, stoppedValue f (fun ω => sSup (Set.range fun n => τn n ω)) ω ∂μ)) := by
  sorry

----------------------------------------------------------------
-- 5. Integrability, UI, and stopping times
----------------------------------------------------------------

lemma integrable_stoppedValue_of_uniformIntegrable
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hUI : UniformIntegrable (fun n => f n) μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hbounded : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry

lemma uniformIntegrable_stoppedValue_truncation
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hUI : UniformIntegrable (fun n => f n) μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) :
    UniformIntegrable (fun N : ι => stoppedValue f (fun ω => min (τ ω) N)) μ := by
  sorry

lemma Lp_stoppedValue
    [LinearOrder ι] {ℱ : Filtration ι m} {p : ℝ≥0∞} [hp : Fact (1 ≤ p)]
    {f : ι → Ω → E} (hf : ∀ n, Memℒp (f n) p μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    Memℒp (stoppedValue f τ) p μ := by
  sorry

lemma L2_stoppedValue_isometry
    [LinearOrder ι] {ℱ : Filtration ι m}
    {f : ι → Ω → ℝ} (hmg : Martingale f ℱ μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    ∫ ω, (stoppedValue f τ ω)^2 ∂μ = ∫ ω, (f N ω)^2 ∂μ := by
  sorry

lemma stoppedValue_bound_in_probability
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hmg : Martingale f ℱ μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) (ε : ℝ) (hε : 0 < ε) :
    μ {ω | |stoppedValue f τ ω| ≥ ε} ≤ μ {ω | supᵢ (fun n => |f n ω|) ≥ ε} := by
  sorry

----------------------------------------------------------------
-- 6. Interactions with optional σ-algebras and processes
----------------------------------------------------------------

lemma measurable_stoppedValue_prog
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hadapted : Adapted ℱ f) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    ProgMeasurable (fun ω => stoppedValue f τ ω) := by
  sorry

lemma predictable_stoppedValue
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hp : PredictableProcess ℱ f) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    PredictableProcess ℱ (fun n ω => stoppedValue f τ ω) := by
  sorry

lemma optional_stoppedValue
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    (ho : OptionalProcess ℱ f) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    OptionalProcess ℱ (fun n ω => stoppedValue f τ ω) := by
  sorry

lemma progressivelyMeasurable_stoppedValue
    [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
    {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hp : ProgMeasurable f) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    ProgMeasurable (fun t ω => stoppedValue f τ ω) := by
  sorry

lemma adapted_stoppedValue
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hf : Adapted ℱ f) {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) :
    Adapted ℱ (fun n ω => stoppedValue f τ ω) := by
  sorry

lemma stoppedValue_predictable_integral
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hp : PredictableProcess ℱ f)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) :
    ∫ ω, stoppedValue f τ ω ∂μ = ∫ ω, f 0 ω ∂μ := by
  sorry

----------------------------------------------------------------
-- 7. Miscellaneous interactions with other topics
----------------------------------------------------------------

lemma stopping_time_image
    [LinearOrder ι] {ℱ : Filtration ι m}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    {φ : WithTop ι → WithTop ι} (hφmono : MonoidHom.id.toMonoidWithZeroHom)
    (hφ : ∀ t, φ t ≤ t) :
    IsStoppingTime ℱ (φ ∘ τ) := by
  sorry

lemma stopping_time_min_seq
    [LinearOrder ι] {ℱ : Filtration ι m}
    (τn : ℕ → Ω → WithTop ι) (hτn : ∀ n, IsStoppingTime ℱ (τn n)) :
    IsStoppingTime ℱ (fun ω => sInf (Set.range fun n => τn n ω)) := by
  sorry

lemma stopping_time_max_seq
    [LinearOrder ι] {ℱ : Filtration ι m}
    (τn : ℕ → Ω → WithTop ι) (hτn : ∀ n, IsStoppingTime ℱ (τn n)) :
    IsStoppingTime ℱ (fun ω => sSup (Set.range fun n => τn n ω)) := by
  sorry

lemma stopping_time_eq_const_of_measurableSpace_eq_bot
    [LinearOrder ι] {ℱ : Filtration ι m}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hbot : τ.measurableSpace = ⊥) :
    ∃ c : WithTop ι, τ = fun _ => c := by
  sorry

lemma stopping_time_eq_top_of_null
    [LinearOrder ι] {ℱ : Filtration ι m}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (h : μ {ω | τ ω < ⊤} = 0) :
    τ = fun _ => ⊤ := by
  sorry

lemma stopping_time_finite_ae
    [LinearOrder ι] {ℱ : Filtration ι m}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (h : ∀ n : ι, μ {ω | τ ω ≤ n} = 1) :
    ∀ᵐ ω ∂μ, τ ω < ⊤ := by
  sorry

lemma stopping_time_bounded_ae
    [LinearOrder ι] {ℱ : Filtration ι m}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hfin : ∀ᵐ ω ∂μ, τ ω < ⊤) :
    ∀ᵐ ω ∂μ, ∃ N : ι, τ ω ≤ N := by
  sorry

lemma stopping_time_tail_event
    [LinearOrder ι] {ℱ : Filtration ι m}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (A : Set Ω)
    (hA : ∀ n, MeasurableSet[ℱ n] A) :
    MeasurableSet[τ.measurableSpace] A := by
  sorry

lemma hitting_time_stopping_time
    [TopologicalSpace β] [OrderClosedTopology β]
    {X : ℝ → Ω → β} {ℱ : Filtration ℝ m}
    (hX : Adapted ℱ X) (t : Set β) (ht : IsClosed t) :
    IsStoppingTime ℱ (fun ω => sInf {s : WithTop ℝ | X s ω ∈ t}) := by
  sorry

lemma exit_time_stopping_time
    [TopologicalSpace β] [OrderClosedTopology β]
    {X : ℝ → Ω → β} {ℱ : Filtration ℝ m}
    (hX : Adapted ℱ X) (D : Set β) (hD : IsOpen D) :
    IsStoppingTime ℱ (fun ω => sInf {s : WithTop ℝ | X s ω ∉ D}) := by
  sorry

lemma optional_sampling_L1_bound
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hmg : Martingale f ℱ μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    ∫ ω, |stoppedValue f τ ω| ∂μ ≤ ∫ ω, |f N ω| ∂μ := by
  sorry

lemma optional_sampling_Lp_bound
    [LinearOrder ι] {ℱ : Filtration ι m} {p : ℝ≥0∞} [Fact (1 ≤ p)]
    {f : ι → Ω → ℝ} (hmg : Martingale f ℱ μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    ∫ ω, (|stoppedValue f τ ω|^p.toReal) ∂μ
      ≤ ∫ ω, (|f N ω|^p.toReal) ∂μ := by
  sorry