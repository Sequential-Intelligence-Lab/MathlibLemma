import Mathlib

variable {α β γ δ E F G ι ι' : Type*}
variable {m : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
variable {μ ν : MeasureTheory.Measure α} {ρ : MeasureTheory.Measure β}
variable [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup G]
variable [NormedSpace ℝ E] [NormedSpace ℝ F]
variable [TopologicalSpace E] [TopologicalSpace F]
variable [MeasureTheory.σFinite μ] [MeasureTheory.σFinite ν]
variable {p q r : ℝ≥0∞} {qR : ℝ}
variable {f g h : α → E} {k : α → F}

/-! ### Scaling and linear maps with eLpNorm -/

open MeasureTheory

lemma eLpNorm_smul_le (c : ℝ) (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x => c • f x) p μ
      ≤ (Real.enorm c) * MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_smul_eq (c : ℝ) (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x => c • f x) p μ
      = (Real.enorm c) * MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm'_smul_eq (c : ℝ) (hf : MeasureTheory.AEStronglyMeasurable f μ) (hq : 0 < qR) :
    MeasureTheory.eLpNorm' (fun x => c • f x) qR μ
      = (Real.enorm c) * MeasureTheory.eLpNorm' f qR μ := by
  sorry

lemma eLpNormEssSup_smul_eq (c : ℝ) :
    MeasureTheory.eLpNormEssSup (fun x => c • f x) μ
      = (Real.enorm c) * MeasureTheory.eLpNormEssSup f μ := by
  sorry

lemma eLpNorm_linearMap_le (T : E →L[ℝ] F)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x => T (f x)) p μ
      ≤ Real.enorm T * MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_linearMap_eq_of_isometry (T : E →L[ℝ] F)
    (hT : ∀ x, ‖T x‖ = ‖x‖)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x => T (f x)) p μ
      = MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_comp_subtype_val
    {s : Set α} {μs : MeasureTheory.Measure s}
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x : s => f x) p μs ≤
      MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_map_le_of_bounded_linearMap
    {mβ : MeasurableSpace β} {ρ : MeasureTheory.Measure β}
    (φ : E →L[ℝ] F) {f : β → E}
    (hf : MeasureTheory.AEStronglyMeasurable f ρ) :
    MeasureTheory.eLpNorm (fun x => φ (f x)) p ρ
      ≤ Real.enorm φ * MeasureTheory.eLpNorm f p ρ := by
  sorry

/-! ### Indicator and restriction lemmas -/

lemma eLpNorm_indicator_le (s : Set α)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (s.indicator f) p μ
      ≤ MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_indicator_eq_of_ae_restrict
    (s : Set α) (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hfg : f =ᵐ[μ.restrict s] g) :
    MeasureTheory.eLpNorm (s.indicator f) p μ
      = MeasureTheory.eLpNorm (s.indicator g) p μ := by
  sorry

lemma eLpNorm_restrict_le (s : Set α)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm f p (μ.restrict s)
      ≤ MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_restrict_indicator_eq (s : Set α)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm f p (μ.restrict s)
      = MeasureTheory.eLpNorm (s.indicator f) p μ := by
  sorry

lemma eLpNorm_restrict_mono {s t : Set α} (hst : s ⊆ t)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm f p (μ.restrict s)
      ≤ MeasureTheory.eLpNorm f p (μ.restrict t) := by
  sorry

/-! ### Comparison lemmas between different exponents -/

lemma eLpNorm_mono_exponent
    (hpq : p ≤ q) (hqpos : 0 < q.toReal) (hf : MeasureTheory.MemLp f q μ) :
    MeasureTheory.eLpNorm f q μ ≤ MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_le_eLpNorm_of_le_one
    (hp : 0 < p.toReal) (hp1 : p ≤ 1)
    (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.eLpNorm f p μ ≤
      MeasureTheory.eLpNorm f 1 μ := by
  sorry

lemma eLpNorm_monotone_in_p
    (hf : MeasureTheory.MemLp f q μ)
    (hpq : p ≤ q) :
    MeasureTheory.eLpNorm f q μ ≤
      MeasureTheory.eLpNorm f p μ := by
  sorry

lemma eLpNorm_tendsto_exponent
    (hf : ∀ r > 0, MeasureTheory.MemLp f r μ)
    {pₙ : ℕ → ℝ≥0∞} (hpₙ : Monotone pₙ)
    (hlim : Tendsto pₙ atTop (𝓝 p)) :
    Tendsto (fun n => MeasureTheory.eLpNorm f (pₙ n) μ) atTop
      (𝓝 (MeasureTheory.eLpNorm f p μ)) := by
  sorry

/-! ### Relations to `snorm` and `snorm'` -/

lemma eLpNorm_eq_snorm_toENNorm
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hp0 : p ≠ 0) (hp_top : p ≠ ∞) :
    MeasureTheory.eLpNorm f p μ
      = MeasureTheory.snorm (fun x => (‖f x‖ₑ : ℝ)) p μ := by
  sorry

lemma eLpNorm'_eq_snorm'
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hqpos : 0 < qR) :
    MeasureTheory.eLpNorm' f qR μ
      = MeasureTheory.snorm' (fun x => (‖f x‖ₑ : ℝ)) qR μ := by
  sorry

lemma eLpNormEssSup_eq_essSup_enorm :
    MeasureTheory.eLpNormEssSup f μ
      = MeasureTheory.essSup (fun x => (‖f x‖ₑ : ℝ≥0∞)) μ := by
  sorry

/-! ### MemLp and integrability -/

lemma MemLp.eLpNorm_finite (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.eLpNorm f p μ < ∞ := by
  sorry

lemma MemLp.aestronglyMeasurable_of_eLpNorm_ne_top
    (hf : MeasureTheory.MemLp f p μ)
    (hfin : MeasureTheory.eLpNorm f p μ ≠ ∞) :
    MeasureTheory.AEStronglyMeasurable f μ := by
  sorry

lemma MemLp_of_eLpNorm_lt_top
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hfin : MeasureTheory.eLpNorm f p μ < ∞) :
    MeasureTheory.MemLp f p μ := by
  sorry

lemma MemLp_of_eLpNormEssSup_lt_top
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hfin : MeasureTheory.eLpNormEssSup f μ < ∞) :
    MeasureTheory.MemLp f ∞ μ := by
  sorry

lemma MemLp_of_forall_restrict_eLpNorm_lt_top
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (h : ∀ s : Set α, MeasurableSet s →
      MeasureTheory.eLpNorm (s.indicator f) p μ < ∞) :
    MeasureTheory.MemLp f p μ := by
  sorry

/-! ### Limit and convergence lemmas in eLpNorm -/

lemma eLpNorm_tendsto_ae_eq_zero
    {fₙ : ℕ → α → E}
    (hfₙ : ∀ n, MeasureTheory.MemLp (fₙ n) p μ)
    (h_lim : (fun n x => fₙ n x) ⇑→ 0 in MeasureTheory.aeStronglyMeasurable μ) :
    Tendsto (fun n => MeasureTheory.eLpNorm (fₙ n) p μ) atTop (𝓝 0) := by
  sorry

lemma eLpNorm_tendsto_of_tendsto_ae
    {fₙ : ℕ → α → E}
    (hfₙ : ∀ n, MeasureTheory.MemLp (fₙ n) p μ)
    (hf : MeasureTheory.MemLp f p μ)
    (hconv : (fun n x => fₙ n x) ⇑→ f in MeasureTheory.aeStronglyMeasurable μ)
    (hdom : ∀ n, MeasureTheory.eLpNorm (fun x => fₙ n x - f x) p μ →ᵐ[μ] 0) :
    Tendsto (fun n => MeasureTheory.eLpNorm (fun x => fₙ n x - f x) p μ)
      atTop (𝓝 0) := by
  sorry

lemma eLpNorm_continuous_at_sub
    (hf : MeasureTheory.MemLp f p μ)
    (hg : MeasureTheory.MemLp g p μ) :
    ContinuousAt (fun (h : α → E) =>
      MeasureTheory.eLpNorm (fun x => h x - g x) p μ) f := by
  sorry

lemma eLpNorm_continuous_at
    (hf : MeasureTheory.MemLp f p μ) :
    ContinuousAt (fun (h : α → E) => MeasureTheory.eLpNorm h p μ) f := by
  sorry

/-! ### Products, Fubini/Tonelli, and currying -/

variable {mα : MeasurableSpace α} {mβ' : MeasurableSpace β}
variable {μ' : MeasureTheory.Measure α} {ρ' : MeasureTheory.Measure β}

lemma eLpNorm_prod_mk_le
    {f : α × β → E}
    (hf : MeasureTheory.AEStronglyMeasurable f (μ.prod ρ)) :
    MeasureTheory.eLpNorm f p (μ.prod ρ)
      ≤ MeasureTheory.eLpNorm (fun x => MeasureTheory.eLpNorm (fun y => f (x,y)) p ρ) p μ := by
  sorry

lemma eLpNorm_fubini_eq
    {f : α × β → E}
    (hf : MeasureTheory.AEStronglyMeasurable f (μ.prod ρ)) (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm f p (μ.prod ρ)
      = MeasureTheory.eLpNorm
          (fun x => MeasureTheory.eLpNorm (fun y => f (x, y)) p ρ) p μ := by
  sorry

lemma eLpNorm_iterated_le
    {f : α × β → E}
    (hf : MeasureTheory.AEStronglyMeasurable f (μ.prod ρ)) :
    MeasureTheory.eLpNorm f p (μ.prod ρ)
      ≤ MeasureTheory.eLpNorm
          (fun y => MeasureTheory.eLpNorm (fun x => f (x, y)) p μ) p ρ := by
  sorry

/-! ### Pullback and pushforward -/

lemma eLpNorm_comp_measurable
    {f : β → α} {g : α → E}
    (hf : Measurable f) (hg : MeasureTheory.AEStronglyMeasurable g μ)
    (μ' : MeasureTheory.Measure β)
    (hμ' : μ' = μ.map f) :
    MeasureTheory.eLpNorm (g ∘ f) p μ' =
      MeasureTheory.eLpNorm g p μ := by
  sorry

lemma MemLp.comp_measurePreserving
    {f : β → α} (hf : MeasureTheory.MeasurePreserving f ρ μ)
    (hg : MeasureTheory.MemLp g p μ) :
    MeasureTheory.MemLp (g ∘ f) p ρ := by
  sorry

lemma eLpNorm_comp_measurePreserving
    {f : β → α} (hf : MeasureTheory.MeasurePreserving f ρ μ)
    (hg : MeasureTheory.AEStronglyMeasurable g μ) :
    MeasureTheory.eLpNorm (g ∘ f) p ρ
      = MeasureTheory.eLpNorm g p μ := by
  sorry

/-! ### Finiteness and essential boundedness -/

lemma eLpNormEssSup_le_of_forall_le
    (C : ℝ≥0∞) (hC : ∀ᵐ x ∂μ, (‖f x‖ₑ : ℝ≥0∞) ≤ C) :
    MeasureTheory.eLpNormEssSup f μ ≤ C := by
  sorry

lemma eLpNorm_le_of_ae_bound
    (C : ℝ) (hC : 0 ≤ C)
    (hbound : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C) (hp0 : 0 < p.toReal) :
    MeasureTheory.eLpNorm f p μ ≤ (Real.toNNReal C) * μ Set.univ ^ (1 / p) := by
  sorry

lemma eLpNormEssSup_lt_of_set_finite
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hμ : μ {x | f x ≠ 0} < ∞) :
    MeasureTheory.eLpNormEssSup f μ < ∞ := by
  sorry

/-! ### Summability and series in eLpNorm -/

lemma eLpNorm_tsum_le
    {fₙ : ι → α → E} (hfₙ : ∀ n, MeasureTheory.AEStronglyMeasurable (fₙ n) μ)
    (hp1 : 1 ≤ p)
    (h_summable : Summable fun n => MeasureTheory.eLpNorm (fₙ n) p μ) :
    MeasureTheory.eLpNorm (fun x => ∑' n, fₙ n x) p μ
      ≤ ∑' n, MeasureTheory.eLpNorm (fₙ n) p μ := by
  sorry

lemma MemLp_tsum_of_summable_eLpNorm
    {fₙ : ℕ → α → E}
    (hfₙ : ∀ n, MeasureTheory.AEStronglyMeasurable (fₙ n) μ)
    (h_summable : Summable fun n => MeasureTheory.eLpNorm (fₙ n) p μ) :
    MeasureTheory.MemLp (fun x => ∑' n, fₙ n x) p μ := by
  sorry

lemma eLpNorm_partial_sum_mono
    {fₙ : ℕ → α → E}
    (hfₙ : ∀ n, MeasureTheory.AEStronglyMeasurable (fₙ n) μ)
    (hp1 : 1 ≤ p) :
    Monotone (fun N =>
      MeasureTheory.eLpNorm (fun x => ∑ n in Finset.range N, fₙ n x) p μ) := by
  sorry

/-! ### Interpolation-style inequalities -/

lemma eLpNorm_interpolation
    {p q r : ℝ≥0∞} (θ : ℝ)
    (hθ : 0 ≤ θ ∧ θ ≤ 1)
    (hpq : 1 / r.toReal = θ / p.toReal + (1 - θ) / q.toReal)
    (hf_p : MeasureTheory.MemLp f p μ)
    (hf_q : MeasureTheory.MemLp f q μ) :
    MeasureTheory.eLpNorm f r μ
      ≤ (MeasureTheory.eLpNorm f p μ) ^ (θ : ℝ≥0∞) *
        (MeasureTheory.eLpNorm f q μ) ^ ((1 - θ : ℝ)) := by
  sorry

/-! ### Inequalities for differences and sums -/

lemma eLpNorm'_sub_le
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hg : MeasureTheory.AEStronglyMeasurable g μ)
    (hq1 : 1 ≤ qR) :
    MeasureTheory.eLpNorm' (f - g) qR μ
      ≤ MeasureTheory.eLpNorm' f qR μ + MeasureTheory.eLpNorm' g qR μ := by
  sorry

lemma eLpNormEssSup_sub_le :
    MeasureTheory.eLpNormEssSup (f - g) μ
      ≤ MeasureTheory.eLpNormEssSup f μ + MeasureTheory.eLpNormEssSup g μ := by
  sorry

lemma eLpNorm_sum_le_of_nonneg [ContinuousAdd E]
    {s : Finset ι} {f : ι → α → E}
    (hf : ∀ i ∈ s, MeasureTheory.AEStronglyMeasurable (f i) μ)
    (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm (fun x => ∑ i in s, f i x) p μ
      ≤ ∑ i in s, MeasureTheory.eLpNorm (f i) p μ := by
  sorry

lemma eLpNormEssSup_finset_sup_le
    {s : Finset ι} {f : ι → α → E} :
    MeasureTheory.eLpNormEssSup (fun x => ∑ i in s, f i x) μ
      ≤ ∑ i in s, MeasureTheory.eLpNormEssSup (f i) μ := by
  sorry

/-! ### Relations with Integrable and IntegrableOn -/

lemma integrable_of_MemLp_one (hf : MeasureTheory.MemLp f 1 μ) :
    Integrable f μ := by
  sorry

lemma integrableOn_of_MemLp_one
    {s : Set α} (hf : MeasureTheory.MemLp (s.indicator f) 1 μ) :
    IntegrableOn f s μ := by
  sorry

lemma MemLp_of_integrable
    (hf : Integrable f μ) :
    MeasureTheory.MemLp f 1 μ := by
  sorry

lemma eLpNorm_le_integral_enorm
    (hf : MeasureTheory.AEStronglyMeasurable f μ) (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm f p μ
      ≤ (∫⁻ x, (‖f x‖ₑ : ℝ≥0∞) ∂μ) ^ (1 / p) := by
  sorry

/-! ### Support and truncations -/

lemma eLpNorm_compact_support_le_of_small_measure
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (K : Set α) (hK : IsCompact K)
    (hμKc : μ Kᶜ ≤ ε)
    (hp0 : 0 < p.toReal) :
    MeasureTheory.eLpNorm (fun x => (K.indicator f) x) p μ
      ≥ MeasureTheory.eLpNorm f p μ - ε := by
  sorry

lemma eLpNorm_truncate_le
    (N : ℝ) (hN : 0 ≤ N)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x => if ‖f x‖ₑ ≤ N then f x else 0) p μ
      ≤ MeasureTheory.eLpNorm f p μ := by
  sorry

/-! ### LpAddConst properties -/

lemma LpAddConst_pos (p : ℝ≥0∞) :
    0 < MeasureTheory.LpAddConst p := by
  sorry

lemma LpAddConst_le_two (p : ℝ≥0∞) :
    MeasureTheory.LpAddConst p ≤ 2 := by
  sorry

lemma LpAddConst_one :
    MeasureTheory.LpAddConst 1 = 1 := by
  sorry

lemma LpAddConst_increasing_on_Icc :
    MonotoneOn MeasureTheory.LpAddConst (Set.Icc (0 : ℝ≥0∞) ∞) := by
  sorry

/-! ### Miscellaneous -/

lemma eLpNorm_eq_zero_iff
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hp0 : 0 < p.toReal) :
    MeasureTheory.eLpNorm f p μ = 0 ↔ f =ᵐ[μ] 0 := by
  sorry

lemma eLpNorm_pos_iff
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hp0 : 0 < p.toReal) :
    0 < MeasureTheory.eLpNorm f p μ ↔ ¬ f =ᵐ[μ] 0 := by
  sorry

lemma eLpNormEssSup_eq_zero_iff :
    MeasureTheory.eLpNormEssSup f μ = 0 ↔ f =ᵐ[μ] 0 := by
  sorry

lemma eLpNorm_eq_eLpNorm_of_ae_eq
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hg : MeasureTheory.AEStronglyMeasurable g μ)
    (hfg : f =ᵐ[μ] g) :
    MeasureTheory.eLpNorm f p μ = MeasureTheory.eLpNorm g p μ := by
  sorry

lemma eLpNormEssSup_eq_eLpNormEssSup_of_ae_eq
    (hfg : f =ᵐ[μ] g) :
    MeasureTheory.eLpNormEssSup f μ
      = MeasureTheory.eLpNormEssSup g μ := by
  sorry

lemma MemLp_of_ae_eq (hf : MeasureTheory.MemLp f p μ)
    (hfg : f =ᵐ[μ] g) :
    MeasureTheory.MemLp g p μ := by
  sorry

lemma MemLp.add_ae_eq_zero
    (hf : MeasureTheory.MemLp f p μ)
    (hz : g =ᵐ[μ] 0) :
    MeasureTheory.MemLp (f + g) p μ := by
  sorry

lemma MemLp.sub_ae_eq_zero
    (hf : MeasureTheory.MemLp f p μ)
    (hz : g =ᵐ[μ] 0) :
    MeasureTheory.MemLp (f - g) p μ := by
  sorry

lemma eLpNorm_add_const_le
    (c : E) (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm (fun x => f x + c) p μ
      ≤ MeasureTheory.eLpNorm f p μ + MeasureTheory.eLpNorm (fun _ : α => c) p μ := by
  sorry

lemma eLpNorm_const_eq
    (c : E) (hp0 : 0 < p.toReal) :
    MeasureTheory.eLpNorm (fun _ : α => c) p μ
      = (‖c‖ₑ : ℝ≥0∞) * μ Set.univ ^ (1 / p) := by
  sorry

lemma eLpNormEssSup_const_eq
    (c : E) :
    MeasureTheory.eLpNormEssSup (fun _ : α => c) μ = (‖c‖ₑ : ℝ≥0∞) := by
  sorry

lemma eLpNorm_le_eLpNormEssSup_mul_measure
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hp0 : 0 < p.toReal) :
    MeasureTheory.eLpNorm f p μ
      ≤ MeasureTheory.eLpNormEssSup f μ * μ Set.univ ^ (1 / p) := by
  sorry