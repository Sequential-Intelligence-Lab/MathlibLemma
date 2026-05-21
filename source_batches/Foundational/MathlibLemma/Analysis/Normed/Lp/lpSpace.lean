import Mathlib

lemma Memℓp_iff {α : Type*} {E : α → Type*} [∀ i, NormedAddCommGroup (E i)]
    (f : ∀ i, E i) (p : ℝ≥0∞) :
    Memℓp f p ↔
      (p = 0 ∧ Set.Finite { i | f i ≠ 0 }) ∨
      (p = ∞ ∧ BddAbove (Set.range fun i => ‖f i‖)) ∨
      (0 < p.toReal ∧ Summable (fun i => ‖f i‖ ^ p.toReal)) := by
  sorry

lemma Memℓp_congr {α : Type*} {E : α → Type*} [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {f g : ∀ i, E i} (hfg : ∀ i, f i = g i) :
    Memℓp f p ↔ Memℓp g p := by
  sorry

lemma Memℓp_congr_ae {α : Type*} {E : α → Type*} [MeasurableSpace α]
    [∀ i, NormedAddCommGroup (E i)] {μ : Measure α} {p : ℝ≥0∞}
    {f g : ∀ i, E i} (hfg : (fun i => f i) =ᵐ[μ] fun i => g i) :
    Memℓp f p → Memℓp g p := by
  sorry

lemma Memℓp_of_sub_mem {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} (h : Memℓp (f - g) p) (hg : Memℓp g p) :
    Memℓp f p := by
  sorry

lemma Memℓp.sub_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} :
    Memℓp (f - g) p ↔ Memℓp (g - f) p := by
  sorry

lemma Memℓp_add_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} :
    Memℓp (f + g) p ↔ Memℓp f p ∧ Memℓp g p := by
  sorry

lemma Memℓp_smul_iff {α : Type*} {E : α → Type*} {𝕜 : Type*}
    [NormedRing 𝕜] [∀ i, NormedAddCommGroup (E i)] [∀ i, Module 𝕜 (E i)]
    [∀ i, IsBoundedSMul 𝕜 (E i)]
    {p : ℝ≥0∞} (c : 𝕜) {f : ∀ i, E i} :
    Memℓp (c • f) p ↔ Memℓp f p := by
  sorry

lemma Memℓp_single_iff {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    Memℓp (Pi.single i x : ∀ i, E i) p := by
  sorry

lemma Memℓp_of_le {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} (hf : Memℓp f p)
    (hfg : ∀ i, ‖g i‖ ≤ ‖f i‖) : Memℓp g p := by
  sorry

lemma Memℓp.of_pointwise_le {α : Type*} {E : α → Type*} {p : ℝ≥0∞}
    [∀ i, NormedAddCommGroup (E i)]
    {f g : ∀ i, E i} (hf : Memℓp f p)
    (hfg : ∀ i, ‖g i‖ ≤ ‖f i‖) :
    Memℓp g p := by
  sorry

lemma Memℓp.summable_norm_rpow {α : Type*} {E : α → Type*} {p : ℝ≥0∞}
    [∀ i, NormedAddCommGroup (E i)] (hp : 0 < p.toReal)
    {f : ∀ i, E i} (hf : Memℓp f p) :
    Summable fun i => (‖f i‖) ^ p.toReal := by
  sorry

lemma Memℓp_ae_eq_of_sub_mem {α : Type*} {E : α → Type*} [MeasurableSpace α]
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} {μ : Measure α}
    {f g : ∀ i, E i} (hfg : (fun i => f i - g i) =ᵐ[μ] 0) (hf : Memℓp f p) :
    Memℓp g p := by
  sorry

lemma Memℓp_infty_sup_norm {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {f : ∀ i, E i} :
    Memℓp f ∞ ↔ ∃ C, 0 ≤ C ∧ ∀ i, ‖f i‖ ≤ C := by
  sorry

lemma Memℓp_zero_iff_finite_support {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {f : ∀ i, E i} :
    Memℓp f (0 : ℝ≥0∞) ↔ f.support.Finite := by
  sorry

lemma Memℓp_infty_of_bddAbove_range_norm {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {f : ∀ i, E i}
    (hf : BddAbove (Set.range fun i => ‖f i‖)) : Memℓp f ∞ := by
  sorry

lemma lp.mem_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (f : lp E p) :
    f ∈ lp E p ↔ True := by
  sorry

lemma lp.ext_iff' {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} {f g : lp E p} :
    f = g ↔ ∀ i, f i = g i := by
  sorry

lemma lp.eq_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (f g : lp E p) :
    f = g ↔ (∀ i, f i = g i) := by
  sorry

lemma lp.norm_nonneg {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f : lp E p) :
    0 ≤ ‖f‖ := by
  sorry

lemma lp.norm_coeFn_le {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {f : lp E p} (i : α) :
    ‖f i‖ ≤ ‖f‖ := by
  sorry

lemma lp.norm_pos_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} {f : lp E p} :
    0 < ‖f‖ ↔ f ≠ 0 := by
  sorry

lemma lp.norm_eq_ciSup' {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    (f : lp E ∞) :
    ‖f‖ = sSup (Set.range fun i => ‖f i‖) := by
  sorry

lemma lp.norm_eq_zero_iff' {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f : lp E p) :
    ‖f‖ = 0 ↔ (∀ i, f i = 0) := by
  sorry

lemma lp.mem_closedBall_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f g : lp E p) (r : ℝ) :
    g ∈ Metric.closedBall f r ↔ ‖g - f‖ ≤ r := by
  sorry

lemma lp.mem_ball_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f g : lp E p) (r : ℝ) :
    g ∈ Metric.ball f r ↔ ‖g - f‖ < r := by
  sorry

lemma lp.summable_norm_rpow {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (hp : 0 < p.toReal) (f : lp E p) :
    Summable fun i => ‖f i‖ ^ p.toReal := by
  sorry

lemma lp.memℓp_iff_summable_rpow {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (hp : 0 < p.toReal) {f : ∀ i, E i} :
    Memℓp f p ↔ Summable (fun i => ‖f i‖ ^ p.toReal) := by
  sorry

lemma lp.norm_le_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (f g : lp E p) :
    ‖f‖ ≤ ‖g‖ ↔ ‖f - g‖ ≤ ‖g‖ := by
  sorry

lemma lp.norm_sum_le {α : Type*} {E : α → Type*} {ι : Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fintype ι]
    {p : ℝ≥0∞} (f : ι → lp E p) :
    ‖∑ i, f i‖ ≤ ∑ i, ‖f i‖ := by
  sorry

lemma lp.norm_finset_sum_le {α : Type*} {E : α → Type*} {ι : Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (s : Finset ι) (f : ι → lp E p) :
    ‖∑ i ∈ s, f i‖ ≤ ∑ i ∈ s, ‖f i‖ := by
  sorry

lemma lp.norm_infty_le_iff {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    {f : lp E ∞} {C : ℝ} :
    ‖f‖ ≤ C ↔ ∀ i, ‖f i‖ ≤ C := by
  sorry

lemma lp.norm_infty_lt_iff {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    {f : lp E ∞} {C : ℝ} :
    ‖f‖ < C ↔ ∀ i, ‖f i‖ < C := by
  sorry

lemma lp.norm_rpow_le_tsum {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (hp : 0 < p.toReal) (f : lp E p) :
    ‖f‖ ^ p.toReal ≤ ∑' i, ‖f i‖ ^ p.toReal := by
  sorry

lemma lp.tsum_rpow_le_norm_rpow {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (hp : 0 < p.toReal) (f : lp E p) :
    ∑' i, ‖f i‖ ^ p.toReal ≤ ‖f‖ ^ p.toReal := by
  sorry

lemma lp.norm_eq_ciSup_apply_real {α : Type*}
    [Nonempty α] {p : ℝ≥0∞} :
    ∀ f : lp (fun _ : α => ℝ) ∞, ‖f‖ = ⨆ i, |f i| := by
  sorry

lemma lp.norm_eq_ciSup_apply_real_nonempty {α : Type*}
    [Nonempty α] :
    ∀ f : ℓ^∞(α), ‖f‖ = ⨆ i, |f i| := by
  sorry

lemma lp.norm_le_ciSup_apply {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    (f : lp E ∞) :
    ‖f‖ ≤ ⨆ i, ‖f i‖ := by
  sorry

lemma lp.norm_le_ciSup_apply' {α : Type*}
    [Nonempty α] :
    ∀ f : ℓ^∞(α), ‖f‖ ≤ ⨆ i, |f i| := by
  sorry

lemma lp.norm_add_le_of_nonneg {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} (f g : lp E p) :
    ‖f + g‖ ≤ ‖f‖ + ‖g‖ := by
  sorry

lemma lp.norm_sub_le_of_nonneg {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} (f g : lp E p) :
    ‖f - g‖ ≤ ‖f‖ + ‖g‖ := by
  sorry

lemma lp.norm_const_smul_le' {α : Type*} {E : α → Type*} {𝕜 : Type*}
    [NormedRing 𝕜] [∀ i, NormedAddCommGroup (E i)]
    [∀ i, Module 𝕜 (E i)] [∀ i, IsBoundedSMul 𝕜 (E i)]
    {p : ℝ≥0∞} (hp : p ≠ 0) (c : 𝕜) (f : lp E p) :
    ‖c • f‖ ≤ ‖c‖ * ‖f‖ := by
  sorry

lemma lp.norm_const_smul_eq {α : Type*} {E : α → Type*} {𝕜 : Type*}
    [NormedDivisionRing 𝕜] [∀ i, NormedAddCommGroup (E i)]
    [∀ i, Module 𝕜 (E i)] [∀ i, IsBoundedSMul 𝕜 (E i)]
    {p : ℝ≥0∞} (hp : p ≠ 0) (c : 𝕜) (f : lp E p) :
    ‖c • f‖ = ‖c‖ * ‖f‖ := by
  sorry

lemma lp.norm_single_le {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)] [NormedRing ℝ]
    [∀ i, Module ℝ (E i)] [∀ i, IsBoundedSMul ℝ (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    ‖lp.single p i x‖ ≤ ‖x‖ := by
  sorry

lemma lp.isometry_single' {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    [Fact (1 ≤ (p : ℝ≥0∞))] (p : ℝ≥0∞) (i : α) :
    Isometry (lp.single p i : E i → lp E p) := by
  sorry

lemma lp.single_support_subset {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    (lp.single p i x).support ⊆ {i} := by
  sorry

lemma lp.single_support_eq {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {i : α} {x : E i} (hx : x ≠ 0) :
    (lp.single p i x).support = {i} := by
  sorry

lemma lp.single_eq_zero_iff {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {i : α} {x : E i} :
    lp.single p i x = 0 ↔ x = 0 := by
  sorry

lemma lp.single_injective {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) :
    Function.Injective (lp.single p i : E i → lp E p) := by
  sorry

lemma lp.single_sum_apply {α ι : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (s : Finset ι) (f : ι → E i) :
    (∑ j ∈ s, lp.single p i (f j)) i =
      ∑ j ∈ s, f j := by
  sorry

lemma lp.single_sum {α ι : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (s : Finset ι) (f : ι → E i) :
    lp.single p i (∑ j ∈ s, f j) =
      ∑ j ∈ s, lp.single p i (f j) := by
  sorry

lemma lp.norm_sub_single_le {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (f : lp E p) (i : α) :
    ‖f - lp.single p i (f i)‖ ≤ ‖f‖ := by
  sorry

lemma lp.tendsto_coordinatewise_of_tendsto
    {α ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {l : Filter α} {F : α → lp E p} {f : lp E p}
    (h : Tendsto F l (𝓝 f)) (i : ι) :
    Tendsto (fun a => F a i) l (𝓝 (f i)) := by
  sorry

lemma lp.tendsto_iff_tendsto_finset
    {ι σ : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {l : Filter σ} {F : σ → lp E p} {f : lp E p} :
    Tendsto F l (𝓝 f) ↔
      (∀ s : Finset ι, Tendsto (fun k => (fun i => F k i) ∘ (Subtype.val : {i // i ∈ s} → ι)) l
        (𝓝 ((fun i => f i) ∘ (Subtype.val : {i // i ∈ s} → ι)))) := by
  sorry

lemma lp.norm_tendsto_of_tendsto
    {ι σ : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} {l : Filter σ} {F : σ → lp E p} {f : lp E p}
    (h : Tendsto F l (𝓝 f)) :
    Tendsto (fun k => ‖F k‖) l (𝓝 ‖f‖) := by
  sorry

lemma lp.eventually_bound_of_tendsto
    {ι σ : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} {l : Filter σ} {F : σ → lp E p} {f : lp E p}
    (h : Tendsto F l (𝓝 f)) :
    ∀ᶠ k in l, ‖F k‖ ≤ ‖f‖ + 1 := by
  sorry

lemma lp.memℓp_of_norm_le {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f : ∀ i, E i} {C : ℝ}
    (hC : 0 ≤ C) (hf : ∀ s : Finset α, ∑ i ∈ s, ‖f i‖ ^ p.toReal ≤ C) :
    Memℓp f p := by
  sorry

lemma lp.norm_le_of_le_pointwise_infty
    {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    {f g : lp E ∞} (h : ∀ i, ‖f i‖ ≤ ‖g i‖) :
    ‖f‖ ≤ ‖g‖ := by
  sorry

lemma lp.norm_le_of_le_pointwise_real_infty
    {ι : Type*} [Nonempty ι]
    {f g : ℓ^∞(ι)} (h : ∀ i, |f i| ≤ |g i|) :
    ‖f‖ ≤ ‖g‖ := by
  sorry

lemma lp.summable_mul_of_lp
    {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p q : ℝ≥0∞} (hpq : p.toReal.HolderConjugate q.toReal)
    (f : lp E p) (g : lp E q) :
    Summable fun i => ‖f i‖ * ‖g i‖ := by
  sorry

lemma lp.hasSum_mul_le
    {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p q : ℝ≥0∞} (hpq : p.toReal.HolderConjugate q.toReal)
    (f : lp E p) (g : lp E q) :
    HasSum (fun i => ‖f i‖ * ‖g i‖) (∑' i, ‖f i‖ * ‖g i‖) := by
  sorry

lemma lp.tsum_mul_le
    {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p q : ℝ≥0∞} (hpq : p.toReal.HolderConjugate q.toReal)
    (f : lp E p) (g : lp E q) :
    ∑' i, ‖f i‖ * ‖g i‖ ≤ ‖f‖ * ‖g‖ := by
  sorry

lemma lp.single_mem_closedBall
    {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    lp.single p i x ∈ Metric.closedBall 0 ‖x‖ := by
  sorry

lemma lp.single_mem_ball
    {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) {x : E i} {r : ℝ}
    (hx : ‖x‖ < r) :
    lp.single p i x ∈ Metric.ball 0 r := by
  sorry

lemma lp.single_tendsto_zero_atTop
    {α : Type*} {E : α → Type*}
    [DecidableEq α] [Infinite α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (x : ∀ i, E i) :
    Tendsto (fun n : Finset α => ∑ i ∈ n, lp.single p i (x i)) atTop (𝓝 x) := by
  sorry

lemma lp.bound_of_tendsto_const
    {ι : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} {F : ℕ → lp E p} {C : ℝ}
    (hC : ∀ n, ‖F n‖ ≤ C) {f : lp E p}
    (hf : Tendsto F atTop (𝓝 f)) :
    ‖f‖ ≤ C := by
  sorry

lemma lp.bddAbove_range_norm_of_bounded
    {ι : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {F : ℕ → lp E p}
    (hF : Bornology.IsBounded (Set.range F)) :
    ∃ C, ∀ n, ‖F n‖ ≤ C := by
  sorry
