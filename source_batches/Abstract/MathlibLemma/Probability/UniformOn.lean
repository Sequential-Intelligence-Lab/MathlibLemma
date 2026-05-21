import Mathlib

variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory

lemma uniformOn_subset_null_of_infinite
    {s t : Set Ω} (hs : s.Infinite) (ht : t ⊆ sᶜ) :
    ProbabilityTheory.uniformOn s t = 0 := by
  sorry

lemma uniformOn_pos_iff {Ω} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) :
    0 < ProbabilityTheory.uniformOn s t ↔ (s ∩ t).Nonempty := by
  sorry

lemma uniformOn_eq_one_iff {Ω} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn s t = 1 ↔ s ⊆ t := by
  sorry

lemma uniformOn_mono {Ω} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) (hsub : t ⊆ u) :
    ProbabilityTheory.uniformOn s t ≤ ProbabilityTheory.uniformOn s u := by
  sorry

lemma uniformOn_eq_uniformOn_of_eqOn
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (ht : t.Finite)
    (h : s = t) :
    ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t := by
  sorry

lemma uniformOn_congr
    [MeasurableSingletonClass Ω]
    {s t : Set Ω}
    (h : s =ᵣ t) :
    ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t := by
  sorry

lemma uniformOn_eq_of_restrict_eq
    [MeasurableSingletonClass Ω]
    {s t : Set Ω}
    (h : (ProbabilityTheory.uniformOn s).restrict s =
         (ProbabilityTheory.uniformOn t).restrict s)
    (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t := by
  sorry

lemma uniformOn_eq_of_forall_singleton
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {μ : Measure Ω}
    (hμ : IsProbabilityMeasure μ)
    (h : ∀ x ∈ s, μ {x} = ProbabilityTheory.uniformOn s {x}) :
    μ = ProbabilityTheory.uniformOn s := by
  sorry

lemma uniformOn_eq_uniformOn_of_forall_singleton
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    (ht : t.Finite) (ht' : t.Nonempty)
    (h : ∀ x, ProbabilityTheory.uniformOn s {x} =
         ProbabilityTheory.uniformOn t {x}) :
    ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t := by
  sorry

lemma uniformOn_apply_eq_card_inter_div_card
    [MeasurableSingletonClass Ω]
    [Fintype Ω]
    (s t : Set Ω) :
    ProbabilityTheory.uniformOn Set.univ t =
      (Nat.card (s ∩ t) : ℝ≥0∞) / Fintype.card Ω := by
  sorry

lemma uniformOn_apply_finite_eq
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) :
    ProbabilityTheory.uniformOn s t =
      ((Nat.card (s ∩ t) : ℝ≥0∞) / Nat.card s) := by
  sorry

lemma uniformOn_apply_singleton_eq
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) {x : Ω} :
    ProbabilityTheory.uniformOn s {x} =
      if x ∈ s then (1 : ℝ≥0∞) / Nat.card s else 0 := by
  sorry

lemma uniformOn_eq_count_cond
    [MeasurableSingletonClass Ω]
    {s : Set Ω} :
    ProbabilityTheory.uniformOn s =
      Measure.count[|s] := by
  sorry

/-! ### 2. Interactions with products and pushforwards -/

lemma uniformOn_prod
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    {s : Set Ω} {t : Set Ω'} (hs : s.Finite) (hs' : s.Nonempty)
    (ht : t.Finite) (ht' : t.Nonempty) :
    ProbabilityTheory.uniformOn (s ×ˢ t) =
      (ProbabilityTheory.uniformOn s).prod (ProbabilityTheory.uniformOn t) := by
  sorry

lemma uniformOn_preimage
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    {f : Ω' → Ω} (hf : Measurable f)
    {s : Set Ω} :
    ProbabilityTheory.uniformOn (f ⁻¹' s) =
      (ProbabilityTheory.uniformOn s).map f := by
  sorry

lemma uniformOn_image_equiv
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    (e : Ω ≃ Ω') (s : Set Ω) :
    ProbabilityTheory.uniformOn (e '' s) =
      (ProbabilityTheory.uniformOn s).map e := by
  sorry

lemma uniformOn_preimage_injective
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    {f : Ω' → Ω} (hf : Measurable f) (hinj : Function.Injective f) (s : Set Ω) :
    ProbabilityTheory.uniformOn (f ⁻¹' s) =
      (ProbabilityTheory.uniformOn s).map f := by
  sorry

lemma uniformOn_map_equiv_univ
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    [Fintype Ω] [Fintype Ω']
    (e : Ω ≃ Ω') :
    (ProbabilityTheory.uniformOn (Set.univ : Set Ω)).map e =
      ProbabilityTheory.uniformOn (Set.univ : Set Ω') := by
  sorry

lemma uniformOn_prod_univ
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    [Fintype Ω] [Fintype Ω'] :
    ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) =
      (ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
        (ProbabilityTheory.uniformOn (Set.univ : Set Ω')) := by
  sorry

/-! ### 3. Independence and conditional probability with uniform measures -/

variable {α : Type*} [MeasurableSpace α]

lemma indep_set_uniformOn_univ
    [MeasurableSingletonClass Ω] [Fintype Ω]
    {s t : Set Ω} :
    ProbabilityTheory.IndepSets (fun _ => s) (fun _ => t)
      (ProbabilityTheory.uniformOn (Set.univ : Set Ω)) := by
  sorry

lemma indep_uniformOn_prod
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    {s : Set Ω} {t : Set Ω'}
    (hs : s.Finite) (hs' : s.Nonempty)
    (ht : t.Finite) (ht' : t.Nonempty) :
    (ProbabilityTheory.uniformOn (s ×ˢ t)).Indep
      (MeasurableEmbedding.fst.measurable)
      (MeasurableEmbedding.snd.measurable) := by
  sorry

lemma cond_uniformOn_eq_uniformOn_inter
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    (ht : MeasurableSet t) :
    ProbabilityTheory.cond (ProbabilityTheory.uniformOn s) t =
      ProbabilityTheory.uniformOn (s ∩ t) := by
  sorry

lemma cond_uniformOn_compl_eq_uniformOn_inter_compl
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    (ht : MeasurableSet t) :
    ProbabilityTheory.cond (ProbabilityTheory.uniformOn s) tᶜ =
      ProbabilityTheory.uniformOn (s ∩ tᶜ) := by
  sorry

/-! ### 4. Expectations and integrals under uniform measures -/

lemma lintegral_uniformOn_const
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {c : ℝ≥0∞} :
    ∫⁻ _x, c ∂(ProbabilityTheory.uniformOn s) = c := by
  sorry

lemma lintegral_uniformOn_indicator
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ∫⁻ x, (Set.indicator t (fun _ => (1 : ℝ≥0∞)) x)
      ∂(ProbabilityTheory.uniformOn s)
      = ProbabilityTheory.uniformOn s t := by
  sorry

lemma integral_uniformOn_eq_average
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {β} [NormedAddCommGroup β] [NormedSpace ℝ β]
    [CompleteSpace β]
    {f : Ω → β} (hf : Measurable f) :
    ∫ x, f x ∂(ProbabilityTheory.uniformOn s) =
      (∑ x in hs.toFinset, f x) / (Nat.card s : ℝ) := by
  sorry

lemma integral_uniformOn_univ_finset
    [MeasurableSingletonClass Ω]
    [Fintype Ω]
    {β} [NormedAddCommGroup β] [NormedSpace ℝ β]
    [CompleteSpace β]
    {f : Ω → β} :
    ∫ x, f x ∂(ProbabilityTheory.uniformOn (Set.univ : Set Ω)) =
      (∑ x, f x) / (Fintype.card Ω : ℝ) := by
  sorry

lemma integral_uniformOn_indicator_eq_probability
    [MeasurableSingletonClass Ω]
    [Fintype Ω]
    {t : Set Ω} :
    ∫ x, (Set.indicator t (fun _ => (1 : ℝ)) x)
      ∂(ProbabilityTheory.uniformOn (Set.univ : Set Ω)) =
      ProbabilityTheory.uniformOn (Set.univ : Set Ω) t := by
  sorry

lemma variance_uniformOn_finset
    [MeasurableSingletonClass Ω]
    {ι} [Fintype ι]
    {β} [NormedRing β] [NormedAlgebra ℝ β] [CompleteSpace β]
    (s : Finset ι) (f : ι → β) :
    ProbabilityTheory.variance
      (ProbabilityTheory.uniformOn (Set.univ : Set ι))
      f =
      (∑ x in s, ‖f x‖^2) / (Fintype.card ι : ℝ) -
      ‖(∑ x in s, f x) / (Fintype.card ι : ℝ)‖^2 := by
  sorry

/-! ### 5. Approximation & limits of uniform measures -/

lemma tendsto_uniformOn_finite_subsets
    [MeasurableSingletonClass Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {K : Set (Set Ω)} (hdir : DirectedOn (· ⊆ ·) K)
    (hfinite : ∀ s ∈ K, s.Finite ∧ s.Nonempty)
    (hcover : (⋃ s ∈ K, s) = Set.univ)
    (hμ : ∀ s ∈ K, μ s = 1) :
    Filter.Tendsto (fun s : K => ProbabilityTheory.uniformOn s)
      Filter.cofinite (𝓝 μ) := by
  sorry

lemma weakConvergence_uniformOn_finset
    [TopologicalSpace Ω] [MeasurableSingletonClass Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {s : ℕ → Set Ω}
    (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hlim : (fun n => (ProbabilityTheory.uniformOn (s n)))
      ⟶ μ) :
    True := by
  -- placeholder lemma to represent weak convergence; structure is nontrivial
  sorry

/-! ### 6. Combinatorial / counting style lemmas -/

lemma card_eq_of_uniformOn_eq
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (ht : t.Finite)
    (hne : s.Nonempty) (hne' : t.Nonempty)
    (h : ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t) :
    Nat.card s = Nat.card t := by
  sorry

lemma uniformOn_inter_card_ratio
    [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn s (t ∩ u) =
      (Nat.card (s ∩ t ∩ u) : ℝ≥0∞) / Nat.card s := by
  sorry

lemma uniformOn_union_card_ratio
    [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    (hdisj : Disjoint t u) :
    ProbabilityTheory.uniformOn s (t ∪ u) =
      ((Nat.card (s ∩ t) + Nat.card (s ∩ u)) : ℝ≥0∞) / Nat.card s := by
  sorry

lemma uniformOn_symmDiff
    [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn s (t ∆ u) =
      ProbabilityTheory.uniformOn s (t \ u) +
      ProbabilityTheory.uniformOn s (u \ t) := by
  sorry

lemma uniformOn_subset_eq_ratio
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hst : t ⊆ s) :
    ProbabilityTheory.uniformOn s t =
      (Nat.card t : ℝ≥0∞) / Nat.card s := by
  sorry

lemma uniformOn_compl_eq_one_sub
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn s tᶜ =
      1 - ProbabilityTheory.uniformOn s t := by
  sorry

lemma uniformOn_union_le_add
    [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) :
    ProbabilityTheory.uniformOn s (t ∪ u) ≤
      ProbabilityTheory.uniformOn s t +
      ProbabilityTheory.uniformOn s u := by
  sorry

lemma uniformOn_inter_le_min
    [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) :
    ProbabilityTheory.uniformOn s (t ∩ u) ≤
      min (ProbabilityTheory.uniformOn s t)
          (ProbabilityTheory.uniformOn s u) := by
  sorry

/-! ### 7. Symmetry / permutation invariance -/

lemma uniformOn_univ_invariant_perm
    [MeasurableSingletonClass Ω]
    [Fintype Ω]
    (σ : Equiv.Perm Ω) :
    (ProbabilityTheory.uniformOn (Set.univ : Set Ω)).map σ =
      ProbabilityTheory.uniformOn (Set.univ : Set Ω) := by
  sorry

lemma uniformOn_invariant_finset_perm
    [MeasurableSingletonClass Ω]
    {ι : Type*} [Fintype ι]
    (s : Finset ι) (σ : Equiv.Perm ι) :
    ProbabilityTheory.uniformOn (↑s : Set ι) =
      ProbabilityTheory.uniformOn (σ '' (↑s : Set ι)) := by
  sorry

lemma uniformOn_image_involutive
    [MeasurableSingletonClass Ω]
    {f : Ω → Ω} (hf : f ∘ f = id)
    (hf_meas : Measurable f)
    {s : Set Ω} :
    ProbabilityTheory.uniformOn (f '' s) =
      (ProbabilityTheory.uniformOn s).map f := by
  sorry

/-! ### 8. Connection to empirical measures -/

variable {X : Type*} [MeasurableSpace X]

lemma empirical_measure_eq_uniformOn
    [MeasurableSingletonClass X]
    {n : ℕ} {x : Fin n → X} :
    ProbabilityTheory.empiricalMeasure x =
      ProbabilityTheory.uniformOn (Set.range x) := by
  sorry

lemma empirical_measure_bind_uniformOn
    [MeasurableSingletonClass X]
    {n : ℕ} {x : Fin n → X} {f : X → Measure X} :
    ProbabilityTheory.empiricalMeasure x >>= f =
      (ProbabilityTheory.uniformOn (Set.range x)).bind f := by
  sorry

/-! ### 9. Martingales / filtrations with uniformOn -/

variable {Ω₀ : Type*} [MeasurableSpace Ω₀]

lemma martingale_uniformOn_indicator
    [MeasurableSingletonClass Ω₀]
    {s : ℕ → Set Ω₀}
    (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hmono : ∀ n, s n ⊆ s (n+1))
    (F : ℕ → MeasurableSpace Ω₀)
    (hF : ∀ n, F n ≤ F (n+1))
    (hFsup : supᵢ F = ‹MeasurableSpace Ω₀›) :
    ProbabilityTheory.Martingale
      (fun n => ProbabilityTheory.uniformOn (s n))
      F := by
  sorry

/-! ### 10. Miscellaneous structural lemmas -/

lemma uniformOn_restrict_subset
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} :
    (ProbabilityTheory.uniformOn s).restrict t =
      ProbabilityTheory.uniformOn (s ∩ t) := by
  sorry

lemma uniformOn_restrict_univ
    [MeasurableSingletonClass Ω]
    {s : Set Ω} :
    (ProbabilityTheory.uniformOn s).restrict Set.univ =
      ProbabilityTheory.uniformOn s := by
  sorry

lemma uniformOn_bind
    [MeasurableSingletonClass Ω]
    {s : Set Ω} {f : Ω → Measure Ω}
    (hs : s.Finite) (hs' : s.Nonempty) (hf : ∀ x ∈ s, IsProbabilityMeasure (f x)) :
    (ProbabilityTheory.uniformOn s).bind f =
      ∑' x, (ProbabilityTheory.uniformOn s {x}) • f x := by
  sorry

lemma uniformOn_add
    [MeasurableSingletonClass Ω]
    {s t : Set Ω}
    (hs : s.Finite) (hs' : s.Nonempty)
    (ht : t.Finite) (ht' : t.Nonempty)
    (hdisj : Disjoint s t) :
    ProbabilityTheory.uniformOn (s ∪ t) =
      ((Nat.card s : ℝ≥0∞) / (Nat.card (s ∪ t)) : ℝ≥0∞) •
        ProbabilityTheory.uniformOn s +
      ((Nat.card t : ℝ≥0∞) / (Nat.card (s ∪ t)) : ℝ≥0∞) •
        ProbabilityTheory.uniformOn t := by
  sorry

lemma uniformOn_sdiff
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hst : t ⊆ s) :
    ProbabilityTheory.uniformOn (s \ t) =
      ((Nat.card (s \ t) : ℝ≥0∞) / Nat.card s) •
        ProbabilityTheory.uniformOn s := by
  sorry

lemma uniformOn_monotone_increasing_family
    [MeasurableSingletonClass Ω]
    {s : ℕ → Set Ω} (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hmono : ∀ n, s n ⊆ s (n+1)) :
    Monotone (fun n => ProbabilityTheory.uniformOn (s n)) := by
  sorry

lemma uniformOn_antitone_decreasing_family
    [MeasurableSingletonClass Ω]
    {s : ℕ → Set Ω} (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hmono : ∀ n, s (n+1) ⊆ s n) :
    Antitone (fun n => ProbabilityTheory.uniformOn (s n)) := by
  sorry

lemma uniformOn_measurable_set
    [MeasurableSingletonClass Ω]
    {s : Set Ω} :
    MeasurableSet s →
    Measurable (fun μ : Measure Ω => ProbabilityTheory.uniformOn s) := by
  sorry

lemma uniformOn_subset_ne_zero_iff
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) :
    ProbabilityTheory.uniformOn s t ≠ 0 ↔ (s ∩ t).Nonempty := by
  sorry

lemma uniformOn_subtype_univ
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn (Set.univ : Set s) =
      (ProbabilityTheory.uniformOn s).map (fun x : s => (x : Ω)) := by
  sorry

lemma uniformOn_subtype
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (ht : t ⊆ s) (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn (Subtype.val ⁻¹' t) =
      (ProbabilityTheory.uniformOn s).map (fun x : s => (x : Ω)) := by
  sorry

lemma uniformOn_le_ae
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) :
    ProbabilityTheory.uniformOn s t ≤
      ProbabilityTheory.uniformOn s s := by
  sorry

lemma uniformOn_pair
    [MeasurableSingletonClass Ω]
    {a b : Ω} (h : a ≠ b) {t : Set Ω} :
    ProbabilityTheory.uniformOn ({a, b} : Set Ω) t =
      ((if a ∈ t then 1 else 0) +
       (if b ∈ t then 1 else 0)) / 2 := by
  sorry

lemma uniformOn_intersection_family
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {ι : Type*} (A : ι → Set Ω) (hfin : Finite ι) :
    ProbabilityTheory.uniformOn s (⋂ i, A i) =
      ?m_1 := by
  /- placeholder: some combinatorial expression in terms of cardinals -/
  sorry