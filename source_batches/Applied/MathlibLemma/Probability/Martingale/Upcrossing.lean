import Mathlib

-- Lemmas related to hitting times, crossing times, and stopping times

lemma hittingBtwn_mono_set_left
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s t : Set ℝ}
    (hst : s ⊆ t) (c N : ι) :
    (hittingBtwn f s c N ≤ hittingBtwn f t c N) := by
  sorry

lemma hittingBtwn_mono_right
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    {c₁ c₂ N : ι} (hc : c₁ ≤ c₂) :
    hittingBtwn f s c₂ N ≤ hittingBtwn f s c₁ N := by
  sorry

lemma hittingBtwn_const_eq_bot
    {ι Ω} [Preorder ι] [OrderBot ι] [InfSet ι]
    (c N : ι) (x : ℝ) :
    hittingBtwn (fun (_ : ι) (_ : Ω) => x) (Set.Icc x x) c N = ⊥ := by
  sorry

lemma hittingBtwn_const_eq_start_or_end
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} (x : ℝ) :
    ∀ {c N : ι}, hittingBtwn (fun (_ : ι) (_ : Ω) => x) (Set.Ioi x) c N = N := by
  sorry

lemma hittingBtwn_eq_left_of_all_mem
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    (h : ∀ i ω, f i ω ∈ s) (c N : ι) :
    hittingBtwn f s c N = c := by
  sorry

lemma hittingBtwn_eq_right_of_none_mem
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    (h : ∀ i ω, f i ω ∉ s) (c N : ι) :
    hittingBtwn f s c N = N := by
  sorry

lemma hittingBtwn_subset_le
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ}
    {s t : Set ℝ} (h : s ⊆ t) (c N : ι) :
    hittingBtwn f t c N ≤ hittingBtwn f s c N := by
  sorry

lemma hittingBtwn_antitone_right
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ} :
    Antitone (fun N : ι => hittingBtwn f s (⊥ : ι) N) := by
  sorry

lemma hittingBtwn_strictMono_left
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} (ω : Ω) :
    StrictMono fun c => hittingBtwn f s c (⊤ : ι) ω := by
  sorry

lemma hittingBtwn_of_monotone_time
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {g : ι → ι}
    (hg : Monotone g) (s : Set ℝ) (c N : ι) :
    hittingBtwn (fun i => f (g i)) s c N =
      hittingBtwn f s (g c) (g N) := by
  sorry

lemma hittingBtwn_comp_time_increasing
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ}
    {φ : ι → ι} (hφ : StrictMono φ) (s : Set ℝ) (c N : ι) :
    hittingBtwn (fun i ω => f (φ i) ω) s c N =
    φ⁻¹' (hittingBtwn f s (φ c) (φ N)) := by
  sorry

lemma hittingBtwn_restrict_le
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N M : ι} (hNM : N ≤ M) :
    hittingBtwn f s c N ≤ hittingBtwn f s c M := by
  sorry

lemma hittingBtwn_mem_iff
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι} (ω : Ω) :
    (∃ i, c ≤ i ∧ i ≤ N ∧ f i ω ∈ s) ↔
      hittingBtwn f s c N ω < N := by
  sorry

lemma hittingBtwn_eq_right_iff
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι} (ω : Ω) :
    hittingBtwn f s c N ω = N ↔
      ∀ i, c ≤ i → i ≤ N → f i ω ∉ s := by
  sorry

lemma hittingBtwn_eq_left_iff
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι} (ω : Ω) :
    hittingBtwn f s c N ω = c ↔ f c ω ∈ s := by
  sorry

lemma hittingBtwn_mono_process
    {ι Ω} [Preorder ι] [InfSet ι]
    {f g : ι → Ω → ℝ} {s : Set ℝ}
    (hfg : ∀ i ω, f i ω ≤ g i ω)
    (hs : IsClosed s)
    (c N : ι) :
    hittingBtwn g s c N ≤ hittingBtwn f s c N := by
  sorry

lemma hittingBtwn_strict_mono_process_Ioi
    {ι Ω} [Preorder ι] [InfSet ι]
    {f : ι → Ω → ℝ} (hf : ∀ i ω, StrictMono fun t : ℝ => f i ω + t)
    (c N : ι) (a : ℝ) :
    hittingBtwn f (Set.Ioi a) c N =
      hittingBtwn f (Set.Ici a) c N := by
  sorry

lemma hittingBtwn_eventually_const
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι}
    (h : ∀ᶠ i in Filter.atTop, ∀ ω, f i ω ∈ s) :
    ∀ᵐ ω, ∃ i, hittingBtwn f s c N ω = i := by
  sorry

-- Lemmas about crossing times specifically

lemma upperCrossingTime_le_of_le_left
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {n m : ℕ} {ω : Ω} (h : m ≤ n) :
    upperCrossingTime a b f N m ω ≤ upperCrossingTime a b f N n ω := by
  sorry

lemma lowerCrossingTime_le_of_le_left
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {n m : ℕ} {ω : Ω} (h : m ≤ n) :
    lowerCrossingTime a b f N m ω ≤ lowerCrossingTime a b f N n ω := by
  sorry

lemma upperCrossingTime_strictMono
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) (hab : a < b) :
    StrictMono fun n => upperCrossingTime a b f N n ω := by
  sorry

lemma lowerCrossingTime_strictMono
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) (hab : a < b) :
    StrictMono fun n => lowerCrossingTime a b f N n ω := by
  sorry

lemma upperCrossingTime_eq_N_iff
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ} {ω : Ω} :
    upperCrossingTime a b f N n ω = N ↔
      ∀ k, n ≤ k → upperCrossingTime a b f N k ω = N := by
  sorry

lemma lowerCrossingTime_eq_N_iff
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ} {ω : Ω} :
    lowerCrossingTime a b f N n ω = N ↔
      ∀ k, n ≤ k → lowerCrossingTime a b f N k ω = N := by
  sorry

lemma upperCrossingTime_le_of_upcrossingsBefore_le
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (hab : a < b)
    (h : upcrossingsBefore a b f N ω ≤ n) :
    N ≤ upperCrossingTime a b f N n ω := by
  sorry

lemma lowerCrossingTime_le_of_upcrossingsBefore_le
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (hab : a < b)
    (h : upcrossingsBefore a b f N ω ≤ n) :
    N ≤ lowerCrossingTime a b f N n ω := by
  sorry

lemma isStoppingTime_upperCrossingTime_succ
    {Ω} {m0 : MeasurableSpace Ω} {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ}
    (hf : Adapted ℱ f) :
    IsStoppingTime ℱ fun ω => (upperCrossingTime a b f N (n+1) ω : ℕ) := by
  sorry

lemma isStoppingTime_lowerCrossingTime_succ
    {Ω} {m0 : MeasurableSpace Ω} {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ}
    (hf : Adapted ℱ f) :
    IsStoppingTime ℱ fun ω => (lowerCrossingTime a b f N (n+1) ω : ℕ) := by
  sorry

lemma stoppedValue_upperCrossingTime_le
    {Ω} {m0 : MeasurableSpace Ω} {f : ℕ → Ω → ℝ} {N n : ℕ}
    {a b : ℝ} {ω : Ω} :
    stoppedValue f (fun ω ↦ (upperCrossingTime a b f N n ω : ℕ)) ω ≤
      max (f N ω) b := by
  sorry

lemma stoppedValue_lowerCrossingTime_ge
    {Ω} {m0 : MeasurableSpace Ω} {f : ℕ → Ω → ℝ} {N n : ℕ}
    {a b : ℝ} {ω : Ω} :
    min (f N ω) a ≤
      stoppedValue f (fun ω ↦ (lowerCrossingTime a b f N n ω : ℕ)) ω := by
  sorry

lemma stoppedValue_between_crossings_mem_Icc
    {Ω} {m0 : MeasurableSpace Ω} {f : ℕ → Ω → ℝ} {N n : ℕ}
    {a b : ℝ} {ω : Ω} (h : a ≤ b) :
    stoppedValue f (fun ω ↦ (lowerCrossingTime a b f N n ω : ℕ)) ω ∈ Set.Icc a b := by
  sorry

lemma upperCrossingTime_increasing_in_b
    {Ω} {f : ℕ → Ω → ℝ} {a b₁ b₂ : ℝ}
    (hb : b₁ ≤ b₂) {N n : ℕ} {ω : Ω} :
    upperCrossingTime a b₂ f N n ω ≤ upperCrossingTime a b₁ f N n ω := by
  sorry

lemma lowerCrossingTime_decreasing_in_a
    {Ω} {f : ℕ → Ω → ℝ} {a₁ a₂ b : ℝ}
    (ha : a₁ ≤ a₂) {N n : ℕ} {ω : Ω} :
    lowerCrossingTime a₁ b f N n ω ≤ lowerCrossingTime a₂ b f N n ω := by
  sorry

lemma crossingTime_symmetry
    {Ω} {f : ℕ → Ω → ℝ} {a b : ℝ} {N n : ℕ} {ω : Ω}
    (h : ∀ k ω, f k ω = -f k ω) :
    upperCrossingTime a b f N n ω = lowerCrossingTime (-b) (-a) (fun n ω => -f n ω) N n ω := by
  sorry

-- Lemmas about upcrossingStrat

lemma upcrossingStrat_support_subset
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) :
    {n | upcrossingStrat a b f N n ω ≠ 0} ⊆ Set.Icc 0 N := by
  sorry

lemma upcrossingStrat_eq_one_iff
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ} {ω : Ω} :
    upcrossingStrat a b f N n ω = 1 ↔
      ∃ k ∈ Finset.range N,
        lowerCrossingTime a b f N k ω ≤ n ∧
        n < upperCrossingTime a b f N (k+1) ω := by
  sorry

lemma upcrossingStrat_zero_outside_interval
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (h : ∀ k < N, f k ω ∉ Set.Icc a b) :
    upcrossingStrat a b f N = 0 := by
  sorry

lemma upcrossingStrat_sum_le_total_variation
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) :
    |∑ k ∈ Finset.range N, upcrossingStrat a b f N k ω * (f (k+1) ω - f k ω)| ≤
      ∑ k ∈ Finset.range N, |f (k+1) ω - f k ω| := by
  sorry

lemma upcrossingStrat_integrable
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ℕ m0} [IsFiniteMeasure μ]
    {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    (hf : Adapted ℱ f) (hinteg : ∀ n, Integrable (f n) μ) :
    ∀ n, Integrable (fun ω => upcrossingStrat a b f N n ω) μ := by
  sorry

lemma upcrossingStrat_predictable
    {Ω} {m0 : MeasurableSpace Ω} {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    (hf : Adapted ℱ f) :
    (∀ n, StronglyMeasurable[ℱ n] (upcrossingStrat a b f N n)) ∧
    (∀ n, Measurable[ℱ (n+1)] (upcrossingStrat a b f N n)) := by
  sorry

lemma upcrossingStrat_eq_indicator_interval
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {ω : Ω} :
    (upcrossingStrat a b f N · ω) =
      (fun n => (∑ k ∈ Finset.range N,
        (Set.Ico (lowerCrossingTime a b f N k ω)
                 (upperCrossingTime a b f N (k+1) ω)).indicator (1 : ℕ → ℝ) n)) := by
  sorry

-- Lemmas about upcrossingsBefore

lemma upcrossingsBefore_monotone_in_N
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hab : a < b) :
    Monotone fun N => upcrossingsBefore a b f N := by
  sorry

lemma upcrossingsBefore_le_of_no_crossing
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hab : a < b) {N : ℕ} {ω : Ω}
    (h : ∀ n ≤ N, f n ω ≤ a ∨ b ≤ f n ω) :
    upcrossingsBefore a b f N ω ≤ 1 := by
  sorry

lemma upcrossingsBefore_eq_zero_of_never_above
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω}
    (h : ∀ n ≤ N, f n ω ≤ a) :
    upcrossingsBefore a b f N ω = 0 := by
  sorry

lemma upcrossingsBefore_eq_zero_of_never_below
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω}
    (h : ∀ n ≤ N, b ≤ f n ω) :
    upcrossingsBefore a b f N ω = 0 := by
  sorry

lemma upcrossingsBefore_additive_in_time
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N M : ℕ} {ω : Ω} (hab : a < b) :
    upcrossingsBefore a b f (N+M) ω ≥
      upcrossingsBefore a b f N ω + upcrossingsBefore a b f M (ω) := by
  sorry

lemma upcrossingsBefore_eq_card_strictCrossings
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω} (hab : a < b) :
    upcrossingsBefore a b f N ω =
      Nat.card {n | n < N ∧ f n ω ≤ a ∧ b ≤ f (n+1) ω} := by
  sorry

lemma upcrossingsBefore_bounded_by_oscillation
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω} (hab : a < b) :
    (b - a) * upcrossingsBefore a b f N ω ≤
      (Real.sup {f n ω | n ≤ N} -
       Real.inf {f n ω | n ≤ N}) := by
  sorry

lemma upcrossingsBefore_increasing_in_b
    {Ω} {a b₁ b₂ : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (hb : b₁ ≤ b₂) :
    upcrossingsBefore a b₂ f N ω ≤ upcrossingsBefore a b₁ f N ω := by
  sorry

lemma upcrossingsBefore_decreasing_in_a
    {Ω} {a₁ a₂ b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (ha : a₁ ≤ a₂) :
    upcrossingsBefore a₁ b f N ω ≤ upcrossingsBefore a₂ b f N ω := by
  sorry

lemma upcrossingsBefore_comp_add_const
    {Ω} {a b c : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω} :
    upcrossingsBefore (a + c) (b + c) (fun n ω => f n ω + c) N ω =
      upcrossingsBefore a b f N ω := by
  sorry

lemma upcrossingsBefore_comp_mul_pos
    {Ω} {a b c : ℝ} (hc : 0 < c)
    {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω} :
    upcrossingsBefore (c*a) (c*b) (fun n ω => c * f n ω) N ω =
      upcrossingsBefore a b f N ω := by
  sorry

lemma upcrossingsBefore_comp_affine_pos
    {Ω} {a b α β : ℝ} (hα : 0 < α)
    {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω} :
    upcrossingsBefore (α*a+β) (α*b+β) (fun n ω => α * f n ω + β) N ω =
      upcrossingsBefore a b f N ω := by
  sorry

-- Lemmas about upcrossings (∞-valued)

lemma upcrossings_le_upcrossingsBefore_succ
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω} :
    upcrossings a b f ω ≤
      ⨆ N, (upcrossingsBefore a b f (N+1) ω : ℝ≥0∞) := by
  sorry

lemma upcrossings_eq_iSup_nat
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω} :
    upcrossings a b f ω = ⨆ N : ℕ, (upcrossingsBefore a b f N ω : ℝ≥0∞) := by
  sorry

lemma upcrossings_finite_of_bounded
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω}
    (h : ∃ K, ∀ N, upcrossingsBefore a b f N ω ≤ K) :
    upcrossings a b f ω < ∞ := by
  sorry

lemma upcrossings_infinite_of_unbounded
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω}
    (h : ∀ K, ∃ N, upcrossingsBefore a b f N ω > K) :
    upcrossings a b f ω = ∞ := by
  sorry

lemma upcrossings_mono_in_b
    {Ω} {a b₁ b₂ : ℝ} {f : ℕ → Ω → ℝ} (hb : b₁ ≤ b₂) {ω : Ω} :
    upcrossings a b₂ f ω ≤ upcrossings a b₁ f ω := by
  sorry

lemma upcrossings_ae_finite_of_martingale_bdd
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ℕ m0} {a b : ℝ}
    {f : ℕ → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hbounded : ∀ n, ∃ C, ∀ᵐ ω ∂μ, |f n ω| ≤ C) :
    ∀ᵐ ω ∂μ, upcrossings a b f ω < ∞ := by
  sorry

lemma upcrossings_eq_zero_of_constant
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hconst : ∀ n ω, f n ω = f 0 ω) :
    upcrossings a b f = fun ω => 0 := by
  sorry

lemma upcrossings_comp_add_const
    {Ω} {a b c : ℝ} {f : ℕ → Ω → ℝ} :
    upcrossings (a + c) (b + c) (fun n ω => f n ω + c) =
      upcrossings a b f := by
  sorry

lemma upcrossings_comp_mul_pos
    {Ω} {a b c : ℝ} (hc : 0 < c) {f : ℕ → Ω → ℝ} :
    upcrossings (c*a) (c*b) (fun n ω => c * f n ω) =
      upcrossings a b f := by
  sorry

-- Integrability and measurability lemmas for upcrossings

lemma measurable_upcrossingsBefore'
    {Ω} {m0 : MeasurableSpace Ω}
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Adapted ℱ f) :
    ∀ N, Measurable (upcrossingsBefore a b f N) := by
  sorry

lemma integrable_upcrossingsBefore'
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Adapted ℱ f) :
    ∀ N, Integrable (fun ω => (upcrossingsBefore a b f N ω : ℝ)) μ := by
  sorry

lemma measurable_upcrossings'
    {Ω} {m0 : MeasurableSpace Ω}
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Adapted ℱ f) :
    Measurable (upcrossings a b f) := by
  sorry

lemma lintegral_upcrossings_le_iSup_lintegral_upcrossingsBefore
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {a b : ℝ} {f : ℕ → Ω → ℝ} :
    ∫⁻ ω, upcrossings a b f ω ∂μ ≤
      ⨆ N, ∫⁻ ω, (upcrossingsBefore a b f N ω : ℝ≥0∞) ∂μ := by
  sorry

lemma ofReal_mul_lintegral_upcrossings_le
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {a b : ℝ} (hab : a < b)
    {f : ℕ → Ω → ℝ} :
    ENNReal.ofReal (b - a) * ∫⁻ ω, upcrossings a b f ω ∂μ
      ≤ ⨆ N, ENNReal.ofReal (b - a) *
          ∫⁻ ω, (upcrossingsBefore a b f N ω : ℝ≥0∞) ∂μ := by
  sorry

-- Interactions with martingales and submartingales

lemma Submartingale.integrable_upcrossingsBefore
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ) :
    ∀ N, Integrable (fun ω => (upcrossingsBefore a b f N ω : ℝ)) μ := by
  sorry

lemma Submartingale.ae_finite_upcrossings
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ)
    (hL2 : ∀ n, Integrable (fun ω => (f n ω)^2) μ) :
    ∀ᵐ ω ∂μ, upcrossings a b f ω < ∞ := by
  sorry

lemma Submartingale.upcrossingsBefore_tendsto
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ)
    (hab : a < b) :
    Tendsto (fun N => (∫ ω, (upcrossingsBefore a b f N ω : ℝ) ∂μ))
      Filter.atTop
      (nhds (∫ ω, (upcrossings a b f ω).toReal ∂μ)) := by
  sorry

lemma Submartingale.upcrossings_finite_ae_of_L1_bdd
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ)
    (hbounded : ∀ n, ∫ ω, |f n ω| ∂μ ≤ C) :
    ∀ᵐ ω ∂μ, upcrossings a b f ω < ∞ := by
  sorry

lemma Submartingale.expectation_upcrossingsBefore_mono
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hab : a < b) :
    Monotone fun N => μ[upcrossingsBefore a b f N] := by
  sorry

lemma Submartingale.expectation_upcrossings_tendsto
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hab : a < b) :
    Tendsto (fun N => μ[upcrossingsBefore a b f N])
      Filter.atTop
      (nhds (∫ ω, (upcrossings a b f ω).toReal ∂μ)) := by
  sorry