import Mathlib

variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory

--------------------------------------------------------------------------------
-- Basic structural and order lemmas for hittingBtwn / hittingAfter
--------------------------------------------------------------------------------

lemma hittingBtwn_mono_set
    [Preorder ι] [InfSet ι] {u : ι → Ω → β} {s t : Set β} {n m : ι}
    (hsub : s ⊆ t) :
    hittingBtwn u s n m ≤ hittingBtwn u t n m := by
  sorry

lemma hittingAfter_mono_set
    [Preorder ι] [InfSet ι] {u : ι → Ω → β} {s t : Set β} {n : ι}
    (hsub : s ⊆ t) :
    hittingAfter u s n ≤ hittingAfter u t n := by
  sorry

lemma hittingBtwn_anti_mono_left
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β} {s : Set β} {n₁ n₂ m : ι}
    (hn : n₁ ≤ n₂) :
    hittingBtwn u s n₂ m ≤ hittingBtwn u s n₁ m := by
  sorry

lemma hittingBtwn_mono_right'
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β} {s : Set β} {n m₁ m₂ : ι}
    (hm : m₁ ≤ m₂) :
    hittingBtwn u s n m₁ ≤ hittingBtwn u s n m₂ := by
  sorry

lemma hittingAfter_anti_mono_start
    [ConditionallyCompleteLinearOrder ι] [InfSet ι] {u : ι → Ω → β} {s : Set β}
    {n₁ n₂ : ι} (hn : n₁ ≤ n₂) :
    hittingAfter u s n₂ ≤ hittingAfter u s n₁ := by
  sorry

lemma hittingAfter_le_hittingBtwn
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} :
    (hittingAfter u s n ≤ fun ω ↦ (hittingBtwn u s n m ω : WithTop ι)) := by
  sorry

lemma hittingBtwn_eq_left_of_subset
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β}
    {s : Set β} {n m : ι} (hnm : n ≤ m)
    (h_all : ∀ ω, u n ω ∈ s) :
    hittingBtwn u s n m = fun _ ↦ n := by
  sorry

lemma hittingAfter_eq_start_of_subset
    [ConditionallyCompleteLinearOrder ι] [InfSet ι] {u : ι → Ω → β}
    {s : Set β} {n : ι}
    (h_all : ∀ ω, u n ω ∈ s) :
    hittingAfter u s n = fun _ ↦ (n : WithTop ι) := by
  sorry

lemma hittingBtwn_eq_right_of_forall_not_mem
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β}
    {s : Set β} {n m : ι}
    (h : ∀ j ∈ Set.Icc n m, ∀ ω, u j ω ∉ s) :
    hittingBtwn u s n m = fun _ ↦ m := by
  sorry

lemma hittingAfter_eq_top_of_forall_not_mem
    [ConditionallyCompleteLinearOrder ι] [InfSet ι] {u : ι → Ω → β}
    {s : Set β} {n : ι}
    (h : ∀ j ≥ n, ∀ ω, u j ω ∉ s) :
    hittingAfter u s n = fun _ ↦ (⊤ : WithTop ι) := by
  sorry

lemma hittingBtwn_id_eq
    [CompleteLattice ι] {s : Set ι} {n m : ι} :
    hittingBtwn (fun i (_ : Ω) => i) s n m = fun _ ↦ sInf (Set.Icc n m ∩ s) := by
  sorry

lemma hittingAfter_id_eq
    [Preorder ι] [InfSet ι] {s : Set ι} {n : ι} :
    hittingAfter (fun i (_ : Ω) => i) s n
      = fun _ ↦ if h : ∃ j, n ≤ j ∧ j ∈ s
                then (sInf {i : ι | n ≤ i ∧ i ∈ s} : ι)
                else (⊤ : WithTop ι) := by
  sorry

--------------------------------------------------------------------------------
-- Interactions with unions, intersections, complements
--------------------------------------------------------------------------------

lemma hittingBtwn_union_le_inf
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s t : Set β} {n m : ι} :
    hittingBtwn u (s ∪ t) n m ≤ fun ω =>
      min (hittingBtwn u s n m ω) (hittingBtwn u t n m ω) := by
  sorry

lemma hittingBtwn_inter_ge_sup
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s t : Set β} {n m : ι} :
    fun ω => max (hittingBtwn u s n m ω) (hittingBtwn u t n m ω)
      ≤ hittingBtwn u (s ∩ t) n m := by
  sorry

lemma hittingAfter_union_le_inf
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι} :
    hittingAfter u (s ∪ t) n ≤ fun ω =>
      min (hittingAfter u s n ω) (hittingAfter u t n ω) := by
  sorry

lemma hittingAfter_inter_ge_sup
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι} :
    fun ω => max (hittingAfter u s n ω) (hittingAfter u t n ω)
      ≤ hittingAfter u (s ∩ t) n := by
  sorry

lemma hittingBtwn_compl_ge
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} :
    fun ω => hittingBtwn u s n m ω
      ≤ hittingBtwn u sᶜ n m ω ∨
      hittingBtwn u sᶜ n m ω = m := by
  sorry

lemma hittingAfter_compl_ge
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} :
    (∀ ω, hittingAfter u s n ω ≤ hittingAfter u sᶜ n ω) ∨
    (∀ ω, hittingAfter u sᶜ n ω = ⊤) := by
  sorry

--------------------------------------------------------------------------------
-- Measurability / stopping-time related lemmas
--------------------------------------------------------------------------------

lemma hittingBtwn_measurable
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β} {s : Set β} {n m₀ : ι}
    (hu : Adapted f u) (hs : MeasurableSet s) :
    Measurable (hittingBtwn u s n m₀) := by
  sorry

lemma hittingAfter_measurable
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β} {s : Set β} {n : ι}
    (hu : Adapted f u) (hs : MeasurableSet s) :
    Measurable (hittingAfter u s n) := by
  sorry

lemma hittingBtwn_isStoppingTime_le
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {s : Set β} {n m₀ i : ι} (hu : Adapted f u) (hs : MeasurableSet s) :
    MeasurableSet {ω | hittingBtwn u s n m₀ ω ≤ i} := by
  sorry

lemma hittingAfter_isStoppingTime_le
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {s : Set β} {n : ι} {i : WithTop ι} (hu : Adapted f u) (hs : MeasurableSet s) :
    MeasurableSet {ω | hittingAfter u s n ω ≤ i} := by
  sorry

lemma hittingAfter_isStoppingTime_lt
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {s : Set β} {n : ι} {i : WithTop ι} (hu : Adapted f u) (hs : MeasurableSet s) :
    MeasurableSet {ω | hittingAfter u s n ω < i} := by
  sorry

lemma isStoppingTime_min_hittingBtwn
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {τ : Ω → WithTop ι} {s : Set β} {N : ι}
    (hτ : IsStoppingTime f τ) (hτbdd : ∀ ω, τ ω ≤ N)
    (hu : Adapted f u) (hs : MeasurableSet s) :
    IsStoppingTime f fun ω =>
      min (τ ω) (hittingBtwn u s (τ ω).untopA N ω : ι) := by
  sorry

lemma stoppedValue_hittingAfter_mem
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : ∃ j, n ≤ j ∧ u j ω ∈ s) :
    stoppedValue u (hittingAfter u s n) ω ∈ s := by
  sorry

--------------------------------------------------------------------------------
-- Relations between different hitting times
--------------------------------------------------------------------------------

lemma hittingBtwn_le_hittingBtwn_of_subset
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {s t : Set β} {n m : ι}
    (hsub : s ⊆ t) :
    hittingBtwn u t n m ≤ hittingBtwn u s n m ∨
    hittingBtwn u s n m = m := by
  sorry

lemma hittingAfter_le_hittingAfter_of_subset
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι}
    (hsub : s ⊆ t) :
    hittingAfter u t n ≤ hittingAfter u s n ∨
    hittingAfter u s n = ⊤ := by
  sorry

lemma hittingBtwn_le_hittingBtwn_of_process_le
    [ConditionallyCompleteLinearOrder ι] [Preorder β]
    {u v : ι → Ω → β} {s : Set β} {n m : ι}
    (hmono : ∀ i ω, u i ω ≤ v i ω)
    (hs_up : IsOrderClosed s) :
    hittingBtwn u s n m ≤ hittingBtwn v s n m := by
  sorry

lemma hittingAfter_le_hittingAfter_of_process_le
    [ConditionallyCompleteLinearOrder ι] [InfSet ι] [Preorder β]
    {u v : ι → Ω → β} {s : Set β} {n : ι}
    (hmono : ∀ i ω, u i ω ≤ v i ω)
    (hs_up : IsOrderClosed s) :
    hittingAfter u s n ≤ hittingAfter v s n := by
  sorry

--------------------------------------------------------------------------------
-- Specialization to ℕ, ℤ, ℝ indices
--------------------------------------------------------------------------------

lemma hittingBtwn_of_nat_lt
    {u : ℕ → Ω → β} {s : Set β} {n m : ℕ} (h : m < n) :
    hittingBtwn u s n m = fun _ ↦ m := by
  sorry

lemma hittingAfter_nat_eq_top_iff
    {u : ℕ → Ω → β} {s : Set β} {n : ℕ} {ω : Ω} :
    hittingAfter u s n ω = ⊤ ↔ ∀ j ≥ n, u j ω ∉ s := by
  sorry

lemma hittingAfter_int_shift
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n k : ι} :
    hittingAfter (fun i ω => u (i + k) ω) s n
      = fun ω ↦ (hittingAfter u s (n + k) ω) - k := by
  sorry

lemma hittingBtwn_real_scale
    [ConditionallyCompleteLinearOrder ℝ]
    {u : ℝ → Ω → β} {s : Set β} {n m a : ℝ} (ha : 0 < a) :
    hittingBtwn (fun t ω => u (a * t) ω) s n m
      = fun ω => (hittingBtwn u s (a * n) (a * m) ω) / a := by
  sorry

--------------------------------------------------------------------------------
-- Behavior under continuous / monotone processes
--------------------------------------------------------------------------------

lemma hittingBtwn_const_process_eq_right
    [ConditionallyCompleteLinearOrder ι]
    {x : β} {s : Set β} {n m : ι} (hmem : x ∈ s) :
    hittingBtwn (fun _ _ : Ω => x) s n m = fun _ => n := by
  sorry

lemma hittingBtwn_const_process_eq_right_not_mem
    [ConditionallyCompleteLinearOrder ι]
    {x : β} {s : Set β} {n m : ι} (hmem : x ∉ s) :
    hittingBtwn (fun _ _ : Ω => x) s n m = fun _ => m := by
  sorry

lemma hittingAfter_const_process_eq
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {x : β} {s : Set β} {n : ι} (hmem : x ∈ s) :
    hittingAfter (fun _ _ : Ω => x) s n = fun _ ↦ (n : WithTop ι) := by
  sorry

lemma hittingAfter_const_process_eq_top
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {x : β} {s : Set β} {n : ι} (hmem : x ∉ s) :
    hittingAfter (fun _ _ : Ω => x) s n = fun _ ↦ (⊤ : WithTop ι) := by
  sorry

lemma hittingBtwn_strictMono_process_unique
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [LinearOrder β]
    {u : ι → Ω → β} {s : Set β} {n m : ι}
    (hmono : ∀ ω, StrictMono fun i => u i ω)
    (hs : IsClosed s) (hne : ∀ ω, ∃! i ∈ Set.Icc n m, u i ω ∈ s) :
    ∀ ω, u (hittingBtwn u s n m ω) ω ∈ s := by
  sorry

--------------------------------------------------------------------------------
-- Approximation by increasing terminal times / decreasing start times
--------------------------------------------------------------------------------

lemma hittingBtwn_sup_right
    [CompleteLattice ι] {u : ι → Ω → β} {s : Set β} {n : ι} {f : ℕ → ι}
    (hmono : Monotone f) :
    (fun ω => sInf (Set.range fun k => hittingBtwn u s n (f k ω) ω))
      ≤ hittingAfter u s n := by
  sorry

lemma hittingAfter_inf_left
    [CompleteLattice ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {f : ℕ → ι}
    (hanti : Antitone f) :
    hittingAfter u s (sInf (Set.range f))
      ≤ fun ω => sInf (Set.range fun k => hittingAfter u s (f k) ω) := by
  sorry

--------------------------------------------------------------------------------
-- Relations with stoppedValue and optional-like constructions
--------------------------------------------------------------------------------

lemma stoppedValue_hittingBtwn_eq
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} {ω : Ω}
    (h : ∃ j ∈ Set.Icc n m, u j ω ∈ s) :
    stoppedValue u (fun ω => (hittingBtwn u s n m ω : ι)) ω
      = u (hittingBtwn u s n m ω) ω := by
  sorry

lemma stoppedValue_hittingAfter_eq
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : hittingAfter u s n ω ≠ ⊤) :
    stoppedValue u (hittingAfter u s n) ω
      = u (hittingAfter u s n ω).untopA ω := by
  sorry

lemma stoppedValue_hittingBtwn_indicator
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → ℝ} {s : Set ℝ} {n m : ι} :
    (stoppedValue u (fun ω => (hittingBtwn u s n m ω : ι)))
      = fun ω => u (hittingBtwn u s n m ω) ω := by
  sorry

--------------------------------------------------------------------------------
-- Products and compositions of processes
--------------------------------------------------------------------------------

lemma hittingBtwn_prod_fst
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {v : ι → Ω → γ} {s : Set β} {n m : ι} :
    hittingBtwn (fun i ω => (u i ω, v i ω)) (s ×ˢ Set.univ) n m
      = hittingBtwn u s n m := by
  sorry

lemma hittingBtwn_prod_snd
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {v : ι → Ω → γ} {t : Set γ} {n m : ι} :
    hittingBtwn (fun i ω => (u i ω, v i ω)) (Set.univ ×ˢ t) n m
      = hittingBtwn v t n m := by
  sorry

lemma hittingAfter_comp
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    [TopologicalSpace β] [TopologicalSpace γ]
    {u : ι → Ω → β} {f : β → γ} {t : Set γ} {n : ι}
    (hf : Continuous f) :
    hittingAfter (fun i ω => f (u i ω)) t n
      = hittingAfter u (f ⁻¹' t) n := by
  sorry

--------------------------------------------------------------------------------
-- Pathwise properties for each ω
--------------------------------------------------------------------------------

lemma hittingBtwn_isLeast
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} {ω : Ω}
    (h : ∃ j ∈ Set.Icc n m, u j ω ∈ s) :
    IsLeast {i : ι | i ∈ Set.Icc n m ∧ u i ω ∈ s} (hittingBtwn u s n m ω) := by
  sorry

lemma hittingAfter_isLeast
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : ∃ j, n ≤ j ∧ u j ω ∈ s) :
    IsLeast {i : ι | n ≤ i ∧ u i ω ∈ s}
      (hittingAfter u s n ω).untopA := by
  sorry

lemma hittingBtwn_eq_iff_le_mem
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m i : ι} {ω : Ω} :
    hittingBtwn u s n m ω = i ↔
      i ∈ Set.Icc n m ∧ u i ω ∈ s ∧
      (∀ j, j ∈ Set.Icc n i → u j ω ∉ s) := by
  sorry

lemma hittingAfter_eq_iff_le_mem
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {i : ι} {ω : Ω} :
    hittingAfter u s n ω = i ↔
      n ≤ i ∧ u i ω ∈ s ∧ (∀ j, n ≤ j → j < i → u j ω ∉ s) := by
  sorry

--------------------------------------------------------------------------------
-- Bounds and comparison lemmas
--------------------------------------------------------------------------------

lemma hittingBtwn_min_right
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {s : Set β} {n m₁ m₂ : ι} :
    hittingBtwn u s n (min m₁ m₂) =
      fun ω => min (hittingBtwn u s n m₁ ω) (hittingBtwn u s n m₂ ω) := by
  sorry

lemma hittingBtwn_max_left
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {s : Set β} {n₁ n₂ m : ι} :
    hittingBtwn u s (max n₁ n₂) m =
      fun ω => max (hittingBtwn u s n₁ m ω) (hittingBtwn u s n₂ m ω) := by
  sorry

lemma hittingAfter_le_sup
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι} :
    hittingAfter u (s ∪ t) n ≤
      fun ω => min (hittingAfter u s n ω) (hittingAfter u t n ω) := by
  sorry

lemma hittingAfter_ge_inf
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι} :
    fun ω => max (hittingAfter u s n ω) (hittingAfter u t n ω)
      ≤ hittingAfter u (s ∩ t) n := by
  sorry

--------------------------------------------------------------------------------
-- Finite index sets and combinatorial versions
--------------------------------------------------------------------------------

lemma hittingBtwn_finite_eq_Min
    [LinearOrder ι] [BoundedLattice ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} {ω : Ω}
    (hfin : (Set.Icc n m).Finite)
    (hex : ∃ j ∈ Set.Icc n m, u j ω ∈ s) :
    hittingBtwn u s n m ω =
      Finset.min' (hfin.toFinset.filter fun i => u i ω ∈ s)
        (by
          sorry
        ) := by
  sorry

lemma hittingBtwn_eq_of_finite_no_gap
    [LinearOrder ι] [BoundedLattice ι]
    {u : ι → Ω → β} {s : Set β} {n m i : ι} {ω : Ω}
    (hfin : (Set.Icc n m).Finite)
    (hi : i ∈ Set.Icc n m)
    (hmin : ∀ j ∈ Set.Icc n i, u j ω ∉ s)
    (himem : u i ω ∈ s) :
    hittingBtwn u s n m ω = i := by
  sorry

--------------------------------------------------------------------------------
-- WithTop / WithBot refinements
--------------------------------------------------------------------------------

lemma hittingAfter_le_of_le_coe
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n i : ι} {ω : Ω}
    (h : hittingAfter u s n ω ≤ i) :
    hittingAfter u s n ω ≤ (i : WithTop ι) := by
  sorry

lemma hittingAfter_lt_of_lt_coe
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n i : ι} {ω : Ω}
    (h : hittingAfter u s n ω < i) :
    hittingAfter u s n ω < (i : WithTop ι) := by
  sorry

lemma hittingAfter_ne_top_of_exists
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : ∃ j, n ≤ j ∧ u j ω ∈ s) :
    hittingAfter u s n ω ≠ ⊤ := by
  sorry

lemma hittingAfter_eq_coe_iff
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {i : ι} {ω : Ω} :
    hittingAfter u s n ω = i ↔
      hittingAfter u s n ω = (i : WithTop ι) := by
  sorry