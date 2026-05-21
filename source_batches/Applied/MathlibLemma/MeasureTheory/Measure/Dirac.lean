import Mathlib

variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/

lemma Measure.dirac_apply_inter_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s ∩ t) :
    Measure.dirac a (s ∩ t) = 1 := by
  sorry

lemma Measure.dirac_apply_inter_left_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) :
    Measure.dirac a (s ∩ t) = Measure.dirac a t := by
  sorry

lemma Measure.dirac_apply_inter_right_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ t) :
    Measure.dirac a (s ∩ t) = Measure.dirac a s := by
  sorry

lemma Measure.dirac_apply_union_of_mem_left {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) :
    Measure.dirac a (s ∪ t) = 1 := by
  sorry

lemma Measure.dirac_apply_union_of_mem_right {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ t) :
    Measure.dirac a (s ∪ t) = 1 := by
  sorry

lemma Measure.dirac_apply_inter_compl {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) (hnot : a ∉ t) :
    Measure.dirac a (s ∩ tᶜ) = 1 := by
  sorry

lemma Measure.dirac_apply_diff_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) (hnot : a ∉ t) :
    Measure.dirac a (s \ t) = 1 := by
  sorry

lemma Measure.dirac_apply_mono {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (hst : s ⊆ t) :
    Measure.dirac a s ≤ Measure.dirac a t := by
  sorry

lemma Measure.dirac_apply_eq_one_of_subset {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (hst : s ⊆ t) (ha : a ∈ s) :
    Measure.dirac a t = 1 := by
  sorry

lemma Measure.dirac_apply_insert_of_ne {a x : α} {s : Set α}
    (hs : MeasurableSet s) (hx : x ≠ a) (ha : a ∈ s) :
    Measure.dirac a (insert x s) = 1 := by
  sorry

lemma Measure.dirac_apply_insert_self (a : α) :
    Measure.dirac a {a} = 1 := by
  sorry

lemma Measure.dirac_apply_subset_singleton_iff {a : α} {s : Set α}
    (hs : MeasurableSet s) :
    s ⊆ {a} ↔ (Measure.dirac a s = 0 ∨ Measure.dirac a s = 1) := by
  sorry

lemma Measure.dirac_apply_image_of_injective {a : α} {f : α → β}
    (hf : Measurable f) (hinj : Function.Injective f) :
    Measure.dirac (f a) = (Measure.dirac a).map f := by
  sorry

lemma Measure.dirac_apply_preimage {a : β} {f : α → β} {s : Set β}
    (hf : Measurable f) (hs : MeasurableSet s) :
    Measure.dirac a s = (Measure.dirac a) (f ⁻¹' f ⁻¹' s) := by
  sorry

lemma Measure.dirac_apply_preimage_eq_dirac {a : α} {f : α → β}
    (hf : Measurable f) :
    (Measure.dirac a).map f = Measure.dirac (f a) := by
  sorry

lemma Measure.dirac_smul (a : α) (c : ℝ≥0∞) :
    c • Measure.dirac a = Measure.dirac a ↔ c = 1 := by
  sorry

lemma Measure.dirac_smul_ne {a : α} {c : ℝ≥0∞} (hc : c ≠ 1) :
    c • Measure.dirac a ≠ Measure.dirac a := by
  sorry

lemma Measure.dirac_smul_injective (a : α) :
    Function.Injective fun c : ℝ≥0∞ => c • Measure.dirac a := by
  sorry

lemma Measure.dirac_smul_eq_dirac_iff {a : α} {c : ℝ≥0∞} :
    c • Measure.dirac a = Measure.dirac a ↔ c = 1 := by
  sorry

lemma Measure.smul_dirac_eq_dirac_iff {a : α} {μ : Measure α} {c : ℝ≥0∞} :
    c • Measure.dirac a = μ ↔ (μ = 0 ∧ c = 0) ∨ (μ = Measure.dirac a ∧ c = 1) := by
  sorry

lemma Measure.dirac_apply_compl_singleton (a x : α) [DecidableEq α] :
    Measure.dirac a ({x}ᶜ) = if a = x then 0 else 1 := by
  sorry

lemma Measure.dirac_apply_compl_singleton_ne (a x : α) (h : a ≠ x) :
    Measure.dirac a ({x}ᶜ) = 1 := by
  sorry

lemma Measure.dirac_apply_compl_singleton_eq (a : α) :
    Measure.dirac a ({a}ᶜ) = 0 := by
  sorry

lemma Measure.dirac_ae_eq_of_ne {a b : α} (h : a ≠ b) :
    (Filter.ae (Measure.dirac a)) ≤ Filter.pure b := by
  sorry

lemma Measure.dirac_ae_nmem_singleton {a b : α} (h : a ≠ b) :
    (∀ᵐ x ∂Measure.dirac a, x ∉ ({b} : Set α)) := by
  sorry

lemma Measure.dirac_ae_mono {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (hst : s ⊆ t) :
    s ∈ Measure.ae (Measure.dirac a) → t ∈ Measure.ae (Measure.dirac a) := by
  sorry

lemma Measure.dirac_isFiniteMeasure_iff (a : α) :
    Measure.IsFiniteMeasure (Measure.dirac a) := by
  sorry

lemma Measure.dirac_isProbabilityMeasure_iff (a : α) :
    Measure.IsProbabilityMeasure (Measure.dirac a) := by
  sorry

lemma Measure.dirac_ne_dirac_iff_exists_measurableSet_of_nontrivial
    [Nonempty α] [MeasurableSingletonClass α] {x y : α} :
    Measure.dirac x ≠ Measure.dirac y ↔
      ∃ s, MeasurableSet s ∧ x ∈ s ∧ y ∉ s := by
  sorry

lemma Measure.dirac_apply_indicator {a : α} {s : Set α}
    (hs : MeasurableSet s) :
    ∫⁻ x, s.indicator (fun _ => (1 : ℝ≥0∞)) x ∂Measure.dirac a
      = s.indicator (fun _ => (1 : ℝ≥0∞)) a := by
  sorry

lemma Measure.dirac_lintegral_eq_eval {a : α} {f : α → ℝ≥0∞}
    (hf : Measurable f) :
    ∫⁻ x, f x ∂Measure.dirac a = f a := by
  sorry

lemma Measure.dirac_integral_eq_eval_real
    {a : α} {f : α → ℝ} (hf : Measurable f) :
    ∫ x, f x ∂Measure.dirac a = f a := by
  sorry

lemma Measure.dirac_integral_eq_eval_realNNNorm
    {a : α} {f : α → ℝ} (hf : Measurable f) :
    ∫ x, ‖f x‖ ∂Measure.dirac a = ‖f a‖ := by
  sorry

lemma Measure.dirac_integral_eq_eval_norm
    {a : α} {f : α → ℝ} (hf : Measurable f) :
    ∫ x, ‖f x‖ ∂Measure.dirac a = ‖f a‖ := by
  sorry

lemma Measure.dirac_lintegral_indicator {a : α} {s : Set α}
    (hs : MeasurableSet s) :
    ∫⁻ x, (s.indicator fun _ => (1 : ℝ≥0∞)) x ∂Measure.dirac a
      = Measure.dirac a s := by
  sorry

lemma Measure.dirac_bind {a : α} {ν : α → Measure β}
    (hν : Measurable fun x => ν x) :
    (Measure.dirac a).bind ν = ν a := by
  sorry

lemma Measure.dirac_join {μ : Measure (Measure α)} :
    (∫⁻ ν, ν ∂μ).map id = μ.bind id := by
  sorry

lemma Measure.dirac_prod_dirac {a : α} {b : β}
    [MeasurableSingletonClass α] [MeasurableSingletonClass β] :
    Measure.dirac (a, b) = Measure.dirac a ⊗ₘ Measure.dirac b := by
  sorry

lemma Measure.dirac_prod_left {a : α} (μ : Measure β)
    [MeasurableSingletonClass α] :
    Measure.dirac a ⊗ₘ μ = μ.map (fun b => (a, b)) := by
  sorry

lemma Measure.dirac_prod_right (μ : Measure α) {b : β}
    [MeasurableSingletonClass β] :
    μ ⊗ₘ Measure.dirac b = μ.map (fun a => (a, b)) := by
  sorry

lemma Measure.dirac_marginal_fst {a : α} {b : β}
    [MeasurableSingletonClass α] [MeasurableSingletonClass β] :
    (Measure.dirac (a, b)).map Prod.fst = Measure.dirac a := by
  sorry

lemma Measure.dirac_marginal_snd {a : α} {b : β}
    [MeasurableSingletonClass α] [MeasurableSingletonClass β] :
    (Measure.dirac (a, b)).map Prod.snd = Measure.dirac b := by
  sorry

lemma Measure.dirac_comp_eq_pushforward {a : α} {f : α → β}
    (hf : Measurable f) :
    Measure.dirac (f a) = Measure.dirac a.map f := by
  sorry

lemma Measure.dirac_tendsto_in_weakTopology
    [TopologicalSpace α] [MeasurableSingletonClass α] {x_n : ℕ → α} {x : α}
    (h : Tendsto x_n atTop (𝓝 x)) :
    Tendsto (fun n => (Measure.dirac (x_n n) : Measure α))
      atTop (𝓝 (Measure.dirac x)) := by
  sorry

lemma Measure.dirac_tendsto_in_weakTopology_seq
    [TopologicalSpace α] [MeasurableSingletonClass α] {x_n : ℕ → α} {x : α}
    (h : Tendsto x_n atTop (𝓝 x)) :
    Tendsto (fun n => (Measure.dirac (x_n n) : Measure α))
      atTop (𝓝 (Measure.dirac x)) := by
  sorry

lemma Measure.dirac_add_dirac_ne_dirac {a b : α} (h : a ≠ b) :
    (Measure.dirac a + Measure.dirac b) ≠ Measure.dirac a := by
  sorry

lemma Measure.dirac_add_dirac_isFinite (a b : α) :
    Measure.IsFiniteMeasure (Measure.dirac a + Measure.dirac b) := by
  sorry

lemma Measure.dirac_add_dirac_isProbability_iff {a b : α} :
    Measure.IsProbabilityMeasure (Measure.dirac a + Measure.dirac b)
      ↔ False := by
  sorry

lemma Measure.dirac_sum_finite {ι : Type*} [Fintype ι] (a : ι → α) :
    (∑ i, Measure.dirac (a i)) (Set.univ : Set α) = (Fintype.card ι) := by
  sorry

lemma Measure.dirac_sum_finite_apply_singleton {ι : Type*} [Fintype ι]
    (a : ι → α) (x : α) :
    (∑ i, Measure.dirac (a i)) {x}
      = (Fintype.card {i : ι // a i = x}) := by
  sorry

lemma Measure.dirac_sum_countable_apply_singleton
    {ι : Type*} [Countable ι] (μ : ι → Measure α) (x : α) :
    (Measure.sum μ) {x} = ∑' i, μ i {x} := by
  sorry

lemma Measure.dirac_sum_over_fiber {ι : Type*} [Fintype ι]
    (f : ι → α) :
    (∑ i, Measure.dirac (f i)) =
      Measure.sum (fun x : Set.range f =>
        Measure.dirac (Classical.choose x.2)) := by
  sorry

lemma Measure.dirac_mutuallySingular_iff {a : α} {μ : Measure α} :
    Measure.dirac a ⟂ μ ↔ μ {a} = 0 := by
  sorry

lemma Measure.dirac_mutuallySingular_iff' {a : α} {μ : Measure α} :
    μ ⟂ Measure.dirac a ↔ μ {a} = 0 := by
  sorry

lemma Measure.dirac_singular_part (μ : Measure α) (a : α) :
    μ.singularPart (Measure.dirac a) {a} = μ {a} := by
  sorry

lemma Measure.dirac_absolutelyContinuous_iff {a : α} {μ : Measure α} :
    Measure.dirac a ≪ μ ↔ μ {a} ≠ 0 := by
  sorry

lemma Measure.dirac_notAbsolutelyContinuous_iff {a : α} {μ : Measure α} :
    ¬ Measure.dirac a ≪ μ ↔ μ {a} = 0 := by
  sorry

lemma Measure.dirac_map_comp {a : α} {f : α → β} {g : β → γ}
    (hf : Measurable f) (hg : Measurable g) :
    (Measure.dirac a).map (g ∘ f) =
      ((Measure.dirac a).map f).map g := by
  sorry

lemma Measure.dirac_measurable_of_subsingleton
    [Subsingleton α] (a : α) :
    (Measure.dirac a) = (⊤ : Measure α) := by
  sorry

lemma Measure.dirac_eq_zero_iff_subsingleton
    [Subsingleton α] (a : α) :
    (Measure.dirac a) = 0 := by
  sorry

lemma Measure.dirac_isAtomic (a : α) :
    Measure.IsAtomic (Measure.dirac a) := by
  sorry

lemma Measure.dirac_noAtoms_iff_false (a : α) :
    Measure.NoAtoms (Measure.dirac a) ↔ False := by
  sorry

lemma Measure.dirac_map_injective
    [SeparatesPoints β] {f : α → β} (hf : Measurable f) :
    Function.Injective fun a : α => (Measure.dirac a).map f := by
  sorry

lemma Measure.dirac_comp_left
    {a : α} {f : α → β} (hf : Measurable f) :
    Measure.dirac a = (Measure.dirac (f a)).map
      (Classical.choice (Classical.decEq β) ∘ f) := by
  sorry

lemma Measure.dirac_comp_right
    {a : α} {f : β → α} (hf : Measurable f) :
    (Measure.dirac a).map f = Measure.dirac (f a) := by
  sorry

lemma Measure.dirac_apply_closedBall
    [PseudoMetricSpace α] [MeasurableSingletonClass α]
    (a x : α) (r : ℝ) :
    Measure.dirac x (Metric.closedBall a r) =
      if dist x a ≤ r then 1 else 0 := by
  sorry

lemma Measure.dirac_apply_ball
    [PseudoMetricSpace α] [MeasurableSingletonClass α]
    (a x : α) {r : ℝ} (hr : 0 < r) :
    Measure.dirac x (Metric.ball a r) =
      if dist x a < r then 1 else 0 := by
  sorry

lemma Measure.dirac_apply_closedBall_self
    [PseudoMetricSpace α] [MeasurableSingletonClass α]
    (x : α) (r : ℝ) (hr : 0 ≤ r) :
    Measure.dirac x (Metric.closedBall x r) = 1 := by
  sorry

lemma Measure.dirac_apply_ball_self
    [PseudoMetricSpace α] [MeasurableSingletonClass α]
    (x : α) {r : ℝ} (hr : 0 < r) :
    Measure.dirac x (Metric.ball x r) = 1 := by
  sorry

lemma Measure.dirac_tsupport_eq_singleton
    [TopologicalSpace α] [MeasurableSingletonClass α]
    (a : α) :
    Measure.tsupport (Measure.dirac a) = {a} := by
  sorry

lemma Measure.dirac_support_eq_singleton
    [TopologicalSpace α] [MeasurableSingletonClass α]
    (a : α) :
    (Measure.dirac a).support = {a} := by
  sorry

lemma Measure.dirac_restrict_of_not_mem {a : α} {s : Set α}
    (hs : MeasurableSet s) (h : a ∉ s) :
    (Measure.dirac a).restrict s = 0 := by
  sorry

lemma Measure.dirac_restrict_of_mem {a : α} {s : Set α}
    (hs : MeasurableSet s) (h : a ∈ s) :
    (Measure.dirac a).restrict s = Measure.dirac a := by
  sorry

lemma Measure.dirac_ae_eq_of_comp {a : α} {f : α → β}
    (hf : Measurable f) :
    f =ᵐ[Measure.dirac a] fun _ => f a := by
  sorry

lemma Measure.dirac_avg_two_points (a b : α) :
    (1 / 2 : ℝ≥0∞) • Measure.dirac a +
      (1 / 2 : ℝ≥0∞) • Measure.dirac b
      ≠ Measure.dirac a := by
  sorry

lemma Measure.dirac_bind_indicator
    {a : α} {ν : α → Measure β} {s : Set α}
    (hs : MeasurableSet s) :
    (Measure.dirac a).bind (fun x => if x ∈ s then ν x else 0)
      = if a ∈ s then ν a else 0 := by
  sorry

lemma Measure.dirac_sub_ne_zero {a b : α} (h : a ≠ b) :
    (Measure.dirac a : Measure α)
      - Measure.dirac b ≠ 0 := by
  sorry

lemma Measure.dirac_ae_eq_of_inducing
    [TopologicalSpace α] [TopologicalSpace β]
    {f : α → β} (hf : Inducing f) (a : α) :
    (fun x => f x) =ᵐ[Measure.dirac a] fun _ => f a := by
  sorry

lemma Measure.dirac_comp_measurableEmbedding
    {f : α → β} (hf : MeasurableEmbedding f) (a : α) :
    (Measure.dirac a).map f = Measure.dirac (f a) := by
  sorry

lemma Measure.dirac_measurableKernel_const
    {a : α} {μ : Measure β} :
    (fun x : α => μ) =ᵐ[Measure.dirac a] fun _ => μ := by
  sorry

lemma Measure.dirac_condKernel_eq_const
    {a : α} {μ : Measure β} :
    (Measure.dirac a).condKernel μ = fun _ => μ := by
  sorry

lemma Measure.dirac_comp_prod_fst_snd
    [MeasurableSingletonClass α] [MeasurableSingletonClass β]
    (a : α) (b : β) :
    (Measure.dirac (a, b)).map (fun p : α × β => p.1) = Measure.dirac a := by
  sorry

lemma Measure.dirac_comp_prod_snd_fst
    [MeasurableSingletonClass α] [MeasurableSingletonClass β]
    (a : α) (b : β) :
    (Measure.dirac (a, b)).map (fun p : α × β => p.2) = Measure.dirac b := by
  sorry

lemma Measure.dirac_symm_prod
    [MeasurableSingletonClass α] [MeasurableSingletonClass β]
    (a : α) (b : β) :
    (Measure.dirac (a, b)).map Prod.swap = Measure.dirac (b, a) := by
  sorry

lemma Measure.dirac_bind_dirac {a : α} (f : α → β) :
    (Measure.dirac a).bind (fun x => Measure.dirac (f x))
      = Measure.dirac (f a) := by
  sorry

lemma Measure.dirac_bind_const {a : α} (μ : Measure β) :
    (Measure.dirac a).bind (fun _ => μ) = μ := by
  sorry

lemma Measure.dirac_subsingleton_unique
    [Subsingleton α] (μ : Measure α) :
    μ = Measure.dirac (Classical.choice inferInstance) := by
  sorry

lemma Measure.dirac_ae_eventually_const
    {a : α} {f : α → β} :
    (∀ᵐ x ∂Measure.dirac a, f x = f a) := by
  sorry

lemma Measure.dirac_ae_eq_const
    {a : α} {f : α → β} :
    f =ᵐ[Measure.dirac a] fun _ => f a := by
  sorry