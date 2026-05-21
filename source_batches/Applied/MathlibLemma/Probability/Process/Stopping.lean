import Mathlib

-- 1. A stopping time taking values in a lower set is bounded above.
lemma IsStoppingTime.exists_upper_bound_range_withTop
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (h : ∃ i : ι, {ω | τ ω ≤ i}.Univ) :
  ∃ i : ι, Set.range τ ⊆ Set.Iic (i : WithTop ι) := by
  sorry

-- 2. Equality of stopping times from equality of all indicator events.
lemma IsStoppingTime.eq_of_indicator_eq
  {Ω ι : Type*} {m : MeasurableSpace Ω} [LinearOrder ι]
  (f : Filtration ι m)
  (τ₁ τ₂ : Ω → WithTop ι)
  (hτ₁ : MeasureTheory.IsStoppingTime f τ₁)
  (hτ₂ : MeasureTheory.IsStoppingTime f τ₂)
  (h : ∀ i, {ω | τ₁ ω ≤ i} =ᵣ[{m}] {ω | τ₂ ω ≤ i}) :
  τ₁ = τ₂ := by
  sorry

-- 3. Minimum of a family of stopping times indexed by a finite type is a stopping time.
lemma IsStoppingTime.iInf_finite
  {Ω ι ι' : Type*} {m : MeasurableSpace Ω} [Preorder ι] [Fintype ι']
  (f : Filtration ι m) (τ : ι' → Ω → WithTop ι)
  (hτ : ∀ j, MeasureTheory.IsStoppingTime f (τ j)) :
  MeasureTheory.IsStoppingTime f (fun ω => ⨅ j, τ j ω) := by
  sorry

-- 4. Maximum of a family of stopping times indexed by a finite type is a stopping time.
lemma IsStoppingTime.iSup_finite
  {Ω ι ι' : Type*} {m : MeasurableSpace Ω} [Preorder ι] [Fintype ι']
  (f : Filtration ι m) (τ : ι' → Ω → WithTop ι)
  (hτ : ∀ j, MeasureTheory.IsStoppingTime f (τ j)) :
  MeasureTheory.IsStoppingTime f (fun ω => ⨆ j, τ j ω) := by
  sorry

-- 5. Composition of a stopping time with a monotone map on the index.
lemma IsStoppingTime.comp_mono
  {Ω ι κ : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [Preorder κ]
  (f : Filtration κ m) (g : κ → ι)
  (hg : Monotone g)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime (f.comap g) τ) :
  MeasureTheory.IsStoppingTime f (fun ω => (WithTop.map g (τ ω))) := by
  sorry

-- 6. A deterministic time is the minimum of a stopping time and a constant.
lemma IsStoppingTime.min_eq_const
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι]
  (f : Filtration ι m) (i : ι) (τ : Ω → WithTop ι) :
  (fun ω => (min (τ ω) i : WithTop ι)) =
    fun ω => MeasureTheory.stoppedValue (fun _ _ => i) τ ω := by
  sorry

-- 7. Stopping time measurability of the stopped index function itself.
lemma IsStoppingTime.untopA_measurable
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι] [TopologicalSpace ι]
  [OrderTopology ι] [FirstCountableTopology ι]
  {f : Filtration ι m} {τ : Ω → WithTop ι}
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hfin : ∀ᵐ ω, τ ω ≠ ⊤) :
  Measurable (fun ω => (τ ω).untopA) := by
  sorry

-- 8. Stopped value of a constant process is constant.
lemma stoppedValue_const_process
  {Ω ι β : Type*} [Nonempty ι] (c : Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedValue (fun _ ω => c ω) τ = c := by
  sorry

-- 9. Stopped process of a constant process is constant in the index.
lemma stoppedProcess_const_process
  {Ω ι β : Type*} [Nonempty ι] [LinearOrder ι]
  (c : Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun _ ω => c ω) τ =
    fun _ ω => c ω := by
  sorry

-- 10. Stopping a process at the zero stopping time yields the initial value.
lemma stoppedProcess_at_zero
  {Ω β : Type*} {m : MeasurableSpace Ω}
  (u : ℕ → Ω → β) :
  MeasureTheory.stoppedProcess u (fun _ => (0 : ℕ∞)) =
    fun _ ω => u 0 ω := by
  sorry

-- 11. If a stopping time is always after a deterministic time, the stopped process agrees before.
lemma stoppedProcess_eq_original_before
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (i : ι)
  (h : ∀ ω, (i : WithTop ι) ≤ τ ω) :
  (fun ω => MeasureTheory.stoppedProcess u τ i ω) =
    fun ω => u i ω := by
  sorry

-- 12. Measurability of the hitting time of a closed set for a cadlag adapted process.
lemma hittingTime_closed_isStoppingTime
  {Ω β ι : Type*} {m : MeasurableSpace Ω}
  [TopologicalSpace β] [MetricSpace β]
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  (f : Filtration ι m) (u : ι → Ω → β)
  (hu : Adapted f u)
  (hu_cadlag : ∀ ω, MeasureTheory.aeStronglyMeasurable (fun i => u i ω) := by infer_instance)
  (K : Set β) (hK : IsClosed K) :
  MeasureTheory.IsStoppingTime f
    (fun ω => sInf {t : WithTop ι | (τ : WithTop ι) = t ∧ u (t.untopA) ω ∈ K}) := by
  sorry

-- 13. Stopped value of a progressively measurable process is measurable w.r.t. the stopping σ-alg.
lemma ProgMeasurable.measurable_stoppedValue'
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Measurable[hτ.measurableSpace] (MeasureTheory.stoppedValue u τ) := by
  sorry

-- 14. A stopped process is progressively measurable w.r.t. the induced filtration.
lemma ProgMeasurable.stoppedProcess_subFiltration
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  MeasureTheory.ProgMeasurable filt (MeasureTheory.stoppedProcess u τ) := by
  sorry

-- 15. Stopped process is adapted with respect to the stopped filtration.
lemma Adapted.adapted_stoppedProcess_stoppingFiltration
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι]
  [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : Adapted filt u)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Adapted filt (MeasureTheory.stoppedProcess u τ) := by
  sorry

-- 16. Stopped process preserves optional measurability.
lemma Optional.measurable_stoppedProcess
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β] [MetrizableSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (hcadlag : ∀ ω, Continuous fun t => u t ω)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  MeasureTheory.ProgMeasurable filt (MeasureTheory.stoppedProcess u τ) := by
  sorry

-- 17. If a process has bounded paths, so does its stopped process.
lemma stoppedProcess_bddRange
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  [Semiring ι] [NormedRing β]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (h : ∀ ω, Bornology.IsBounded (Set.range fun i => u i ω)) :
  ∀ ω, Bornology.IsBounded (Set.range fun i => MeasureTheory.stoppedProcess u τ i ω) := by
  sorry

-- 18. Stopped process preserves pathwise Lipschitz continuity in time.
lemma stoppedProcess_lipschitz_in_time
  {Ω ι β : Type*} [LinearOrder ι] [Semiring ι]
  [NormedRing β] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (L : ℝ)
  (hLip : ∀ ω, LipschitzWith (Real.toNNReal L) fun t => u t ω) :
  ∀ ω, LipschitzWith (Real.toNNReal L) fun t => MeasureTheory.stoppedProcess u τ t ω := by
  sorry

-- 19. Stopped value of a martingale is integrable if the time is bounded.
lemma integrable_stoppedValue_martingale
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (hu : MeasureTheory.Martingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  Integrable (MeasureTheory.stoppedValue u τ) μ := by
  sorry

-- 20. Optional sampling inequality for submartingales at bounded times.
lemma submartingale_stoppedValue_le
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (hu : MeasureTheory.Submartingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {i : ι} (hbd : ∀ ω, τ ω ≤ i) :
  ∫ ω, ‖MeasureTheory.stoppedValue u τ ω‖ ∂μ
  ≤ ∫ ω, ‖u i ω‖ ∂μ := by
  sorry

-- 21. Monotonicity of stopped times yields monotonicity of stopped values for monotone processes.
lemma stoppedValue_mono_in_time
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ₁ τ₂ : Ω → WithTop ι)
  (hmono : ∀ ω, Monotone fun t => u t ω)
  (hle : ∀ ω, τ₁ ω ≤ τ₂ ω) :
  ∀ ω, u (τ₁ ω).untopA ω ≤ u (τ₂ ω).untopA ω := by
  sorry

-- 22. Stopped process preserves pathwise monotonicity in time.
lemma stoppedProcess_mono_in_time
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hmono : ∀ ω, Monotone fun t => u t ω) :
  ∀ ω, Monotone fun t => MeasureTheory.stoppedProcess u τ t ω := by
  sorry

-- 23. Stopped process of an increasing adapted process is again increasing in time.
lemma Adapted.stoppedProcess_mono
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [Nonempty ι]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : Adapted filt u)
  (hmono : ∀ ω, Monotone fun t => u t ω)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  ∀ ω, Monotone fun t => MeasureTheory.stoppedProcess u τ t ω := by
  sorry

-- 24. If a stopping time is almost surely finite, stopped value is defined μ-a.e.
lemma ae_finite_stoppingTime_untopA
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Preorder ι]
  (τ : Ω → WithTop ι)
  (h : ∀ᵐ ω ∂μ, τ ω ≠ ⊤) :
  ∀ᵐ ω ∂μ, ∃ t : ι, τ ω = t := by
  sorry

-- 25. Stopped value independent of choice of `untopA` on {τ = ⊤}.
lemma stoppedValue_ae_eq_on_ne_top
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (h : ∀ᵐ ω ∂μ, τ ω ≠ ⊤) :
  (fun ω => u (τ ω).untopA ω)
    =ᵐ[μ]
  (fun ω => u (τ ω).untopD (Classical.arbitrary ι) ω) := by
  sorry

-- 26. For stopping times τ ≤ σ, stopped process at σ equals stopped value of stopped process at τ.
lemma stoppedProcess_stopped_again
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ σ : Ω → WithTop ι)
  (hle : ∀ ω, τ ω ≤ σ ω) :
  MeasureTheory.stoppedProcess u σ =
    fun t ω => MeasureTheory.stoppedProcess (MeasureTheory.stoppedProcess u τ) σ t ω := by
  sorry

-- 27. Stopped process with τ = ⊤ is identically the original process.
lemma stoppedProcess_at_top
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) :
  MeasureTheory.stoppedProcess u (fun _ => (⊤ : WithTop ι)) = u := by
  sorry

-- 28. Stopped value with τ = ⊤ equals evaluation at arbitrary index a.e. if paths are eventually constant.
lemma stoppedValue_at_top_of_eventuallyConst
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β)
  (hconst : ∀ᵐ ω ∂μ, ∀ i j, u i ω = u j ω) :
  MeasureTheory.stoppedValue u (fun _ => (⊤ : WithTop ι)) =ᵐ[μ]
    fun ω => u (Classical.arbitrary ι) ω := by
  sorry

-- 29. Stopped process at deterministic time t is the same as truncation in time.
lemma stoppedProcess_det
  {Ω ι β : Type*} [LinearOrder ι]
  (u : ι → Ω → β) (t : ι) :
  MeasureTheory.stoppedProcess u (fun _ => (t : WithTop ι)) =
    fun i ω => u (min i t) ω := by
  sorry

-- 30. Stopped process of a càdlàg process is càdlàg.
lemma cadlag_stoppedProcess
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι] [MetricSpace β]
  (u : ι → Ω → β)
  (hcadlag : ∀ ω, Filter.HasCountableBasis (nhds (0 : ι)) (fun n : ℕ => True) (fun _ => Set.univ))
  (τ : Ω → WithTop ι) :
  ∀ ω, Filter.HasCountableBasis (nhds (0 : ι)) (fun n : ℕ => True) (fun _ => Set.univ) := by
  sorry

-- 31. Independence of stopped values under independent stopping times.
lemma stoppedValue_indep
  {Ω ι β γ : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β) (v : ι → Ω → γ)
  (τ σ : Ω → WithTop ι)
  (hindep : MeasureTheory.IndepFun τ σ μ)
  (hfin : ∀ᵐ ω ∂μ, τ ω ≠ ⊤ ∧ σ ω ≠ ⊤) :
  MeasureTheory.IndepFun
    (MeasureTheory.stoppedValue u τ)
    (MeasureTheory.stoppedValue v σ) μ := by
  sorry

-- 32. Stopped value preserves symmetry of a process.
lemma stoppedValue_symm
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (u : ι → Ω → E)
  (τ : Ω → WithTop ι)
  (hsymm : ∀ i, MeasureTheory.Symmetric (u i) μ) :
  MeasureTheory.Symmetric (MeasureTheory.stoppedValue u τ) μ := by
  sorry

-- 33. Stopped process of a process with stationary increments has stationary increments.
lemma stoppedProcess_stationary_increments
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [AddGroup ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (u : ι → Ω → E)
  (hstat : ∀ s t, s ≤ t →
    (u t - u s) =ᵐ[μ] (u (t - s) - u 0))
  (τ : Ω → WithTop ι) :
  ∀ s t, s ≤ t →
    (MeasureTheory.stoppedProcess u τ t - MeasureTheory.stoppedProcess u τ s)
    =ᵐ[μ]
    (u (t - s) - u 0) := by
  sorry

-- 34. Stopped value of a predictable process is measurable w.r.t. the predictable σ-algebra.
lemma stoppedValue_predictable_measurable
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.PredictableProcess filt u)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Measurable[hτ.measurableSpace] (MeasureTheory.stoppedValue u τ) := by
  sorry

-- 35. Stopping time generated by hitting a Borel set is a stopping time.
lemma hittingTime_isStoppingTime
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  [TopologicalSpace β] [MeasurableSpace β] [BorelSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (A : Set β) (hA : MeasurableSet A) :
  MeasureTheory.IsStoppingTime filt
    (fun ω => sInf {t : WithTop ι | (t ≠ ⊤) ∧ u t.untopA ω ∈ A}) := by
  sorry

-- 36. Stopped process respects linearity.
lemma stoppedProcess_add
  {Ω ι β : Type*} [LinearOrder ι]
  [AddGroup β]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ
    =
  fun i ω => MeasureTheory.stoppedProcess u τ i ω
    + MeasureTheory.stoppedProcess v τ i ω := by
  sorry

-- 37. Stopped process of scalar multiple.
lemma stoppedProcess_smul
  {Ω ι β : Type*} [LinearOrder ι]
  [SMul ℝ β] [IsScalarTower ℝ β β]
  (c : ℝ) (u : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ
    =
  fun i ω => c • MeasureTheory.stoppedProcess u τ i ω := by
  sorry

-- 38. Stopped value respects addition.
lemma stoppedValue_add
  {Ω ι β : Type*} [Nonempty ι] [AddGroup β]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedValue (fun i ω => u i ω + v i ω) τ
    =
  fun ω => MeasureTheory.stoppedValue u τ ω
    + MeasureTheory.stoppedValue v τ ω := by
  sorry

-- 39. Stopped value of scalar multiple.
lemma stoppedValue_smul
  {Ω ι β : Type*} [Nonempty ι]
  [SMul ℝ β] [IsScalarTower ℝ β β]
  (c : ℝ) (u : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedValue (fun i ω => c • u i ω) τ
    =
  fun ω => c • MeasureTheory.stoppedValue u τ ω := by
  sorry

-- 40. Stopped process preserves integrability under suitable bounds.
lemma integrable_stoppedProcess_bdd
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [FirstCountableTopology ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [Nonempty ι]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (τ : Ω → WithTop ι)
  (hu : ∀ i, Integrable (u i) μ)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  ∀ i, Integrable (MeasureTheory.stoppedProcess u τ i) μ := by
  sorry

-- 41. Monotone convergence for stopped processes (pointwise).
lemma stoppedProcess_tendsto_id
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  (u : ι → Ω → β) (τ_n : ℕ → Ω → WithTop ι)
  (hmono : ∀ n ω, τ_n n ω ≤ τ_n (n+1) ω)
  (hlim : ∀ ω, (⨆ n, τ_n n ω) = ⊤) :
  ∀ i ω, Filter.Tendsto (fun n => MeasureTheory.stoppedProcess u (τ_n n) i ω)
    Filter.atTop (nhds (u i ω)) := by
  sorry

-- 42. Bounded convergence for stopped values (integral).
lemma stoppedValue_integral_tendsto
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (u : ι → Ω → E)
  (τ_n : ℕ → Ω → WithTop ι)
  (τ : Ω → WithTop ι)
  (hτn : ∀ n, ∀ᵐ ω ∂μ, τ_n n ω ≠ ⊤)
  (hτ : ∀ᵐ ω ∂μ, τ ω ≠ ⊤)
  (hlim : ∀ᵐ ω ∂μ, Filter.Tendsto (fun n => (τ_n n ω)) Filter.atTop (nhds (τ ω)))
  (hbd : ∃ C, ∀ n, ∀ᵐ ω ∂μ, ‖MeasureTheory.stoppedValue u (τ_n n) ω‖ ≤ C)
  (hint : ∀ n, Integrable (MeasureTheory.stoppedValue u (τ_n n)) μ)
  (hintτ : Integrable (MeasureTheory.stoppedValue u τ) μ) :
  Filter.Tendsto (fun n =>
    ∫ ω, MeasureTheory.stoppedValue u (τ_n n) ω ∂μ)
    Filter.atTop
    (nhds (∫ ω, MeasureTheory.stoppedValue u τ ω ∂μ)) := by
  sorry

-- 43. Stopped value is constant on levels where τ is constant.
lemma stoppedValue_const_on
  {Ω ι β : Type*} [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (i : ι) :
  Set.PairwiseOn {ω | τ ω = i} (fun x y => MeasureTheory.stoppedValue u τ x =
    MeasureTheory.stoppedValue u τ y) := by
  sorry

-- 44. Stopped process evaluated at τ equals stopped value.
lemma stoppedProcess_eval_at_τ
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) :
  (fun ω => MeasureTheory.stoppedProcess u τ (τ ω).untopA ω) =
    MeasureTheory.stoppedValue u τ := by
  sorry

-- 45. Adaptedness of stopped value from progressive measurability.
lemma ProgMeasurable.adapted_stoppedValue
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι]
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Adapted (fun _ => hτ.measurableSpace) (fun _ ω => MeasureTheory.stoppedValue u τ ω) := by
  sorry

-- 46. Conditional expectation of stopped value given stopped σ-algebra equals stopped value for martingale.
lemma condexp_stoppedValue_martingale
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m)
  (u : ι → Ω → E) (hu : MeasureTheory.Martingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  [SigmaFinite (μ.trim hτ.measurableSpace_le)] :
  μ[MeasureTheory.stoppedValue u τ|hτ.measurableSpace]
    =ᵐ[μ]
  MeasureTheory.stoppedValue u τ := by
  sorry

-- 47. Suprema over stopping times for pathwise sup is measurable.
lemma measurable_sup_stoppedValue
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι]
  [TopologicalSpace β] [OrderClosedTopology β]
  (u : ι → Ω → β)
  (T : Set (Ω → WithTop ι))
  (hT : ∀ τ ∈ T, Measurable τ)
  (ht : T.Nonempty) :
  Measurable fun ω => sSup (Set.image (fun τ => MeasureTheory.stoppedValue u τ ω) T) := by
  sorry

-- 48. Stopped process is zero after τ for processes that are constant afterwards.
lemma stoppedProcess_constAfter
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hconst : ∀ ω i j, (i : WithTop ι) ≥ τ ω → (j : WithTop ι) ≥ τ ω → u i ω = u j ω) :
  ∀ i ω, (i : WithTop ι) ≥ τ ω →
    MeasureTheory.stoppedProcess u τ i ω = MeasureTheory.stoppedValue u τ ω := by
  sorry

-- 49. If τ ≤ i, then stopped process at time i equals stopped value at τ.
lemma stoppedProcess_eq_stoppedValue_of_ge
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (i : ι)
  (h : ∀ ω, τ ω ≤ i) :
  (fun ω => MeasureTheory.stoppedProcess u τ i ω)
    = MeasureTheory.stoppedValue u τ := by
  sorry

-- 50. Stopped process is non-anticipative: depends only on τ and path until min(i, τ).
lemma stoppedProcess_nonanticipative
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (i : ι) :
  ∀ ω₁ ω₂,
    τ ω₁ = τ ω₂ →
    (∀ t ≤ min i (τ ω₁).untopA, u t ω₁ = u t ω₂) →
    MeasureTheory.stoppedProcess u τ i ω₁ =
      MeasureTheory.stoppedProcess u τ i ω₂ := by
  sorry

-- 51. Lp-boundedness of stopped values under uniform Lp bounds of the process.
lemma memLp_stoppedValue_uniform
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (u : ι → Ω → E) (p : ℝ≥0∞)
  (τ : Ω → WithTop ι)
  (hu : ∀ i, MemLp (u i) p μ)
  (hbd : ∀ i j, MemLp (u i - u j) p μ) :
  MemLp (MeasureTheory.stoppedValue u τ) p μ := by
  sorry

-- 52. If τ is deterministic, then stopped value reduces to deterministic time evaluation.
lemma stoppedValue_det
  {Ω ι β : Type*} [Nonempty ι]
  (u : ι → Ω → β) (t : ι) :
  MeasureTheory.stoppedValue u (fun _ => (t : WithTop ι)) =
    fun ω => u t ω := by
  sorry

-- 53. Characterization of IsStoppingTime by preimages of singleton sets.
lemma IsStoppingTime_iff_measurable_eq_singleton
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι] [Countable ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι) :
  MeasureTheory.IsStoppingTime f τ
  ↔ ∀ i : ι, MeasurableSet[f i] {ω | τ ω = i} := by
  sorry

-- 54. If τ is measurable w.r.t. f i, then it is a stopping time bounded by i.
lemma IsStoppingTime_of_measurable_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι) (i : ι)
  (hτ : Measurable[f i] τ) :
  MeasureTheory.IsStoppingTime f τ := by
  sorry

-- 55. Intersection of two stopping σ-algebras is still contained in the global measurable space.
lemma IsStoppingTime.measurableSpace_inf_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι]
  (f : Filtration ι m) (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hσ : MeasureTheory.IsStoppingTime f σ) :
  hτ.measurableSpace ⊓ hσ.measurableSpace ≤ m := by
  sorry

-- 56. For τ ≤ σ, σ-algebra of τ is contained in σ-algebra of σ.
lemma IsStoppingTime.measurableSpace_mono_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι]
  (f : Filtration ι m)
  (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hσ : MeasureTheory.IsStoppingTime f σ)
  (hle : ∀ ω, τ ω ≤ σ ω) :
  hτ.measurableSpace ≤ hσ.measurableSpace := by
  sorry

-- 57. Conditional expectation with respect to min of two stopping times is equal on {τ ≤ σ}.
lemma condexp_min_stopping_eq_on_le
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m) (f : Ω → E)
  (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  (hσ : MeasureTheory.IsStoppingTime filt σ)
  [SigmaFinite (μ.trim (hτ.min hσ).measurableSpace_le)] :
  μ[f|(hτ.min hσ).measurableSpace]
    =ᵐ[μ.restrict {ω | τ ω ≤ σ ω}]
  μ[f|hτ.measurableSpace] := by
  sorry

-- 58. Optional sampling for nonnegative supermartingales at bounded stopping times.
lemma supermartingale_stoppedValue_le
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedLinearOrderedGroup E] [NormedSpace ℝ E]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (hu : MeasureTheory.Supermartingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  ∫ ω, MeasureTheory.stoppedValue u τ ω ∂μ
  ≤ ∫ ω, u N ω ∂μ := by
  sorry

-- 59. Stopped process at increasing sequence of times converges pointwise.
lemma stoppedProcess_tendsto_of_increasing
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ_n : ℕ → Ω → WithTop ι)
  (τ : Ω → WithTop ι)
  (hmono : ∀ n ω, τ_n n ω ≤ τ_n (n+1) ω)
  (hlim : ∀ ω, Filter.Tendsto (fun n => τ_n n ω) Filter.atTop (nhds (τ ω))) :
  ∀ i ω, Filter.Tendsto (fun n => MeasureTheory.stoppedProcess u (τ_n n) i ω)
    Filter.atTop (nhds (MeasureTheory.stoppedProcess u τ i ω)) := by
  sorry

-- 60. Stopped value map preserves independence of increments of Lévy processes.
lemma stoppedValue_indepIncrements
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [AddGroup ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (X : ι → Ω → E)
  (hlevy : ∀ i j, i < j → MeasureTheory.IndepFun (X j - X i) (X i) μ)
  (τ : Ω → WithTop ι)
  (hτ : Measurable τ) :
  ∀ h : ι, MeasureTheory.IndepFun
    (fun ω => MeasureTheory.stoppedValue X τ ω - X h ω)
    (X h) μ := by
  sorry

-- 61. Quadratic variation of stopped martingale equals stopped quadratic variation.
lemma stopped_quadraticVariation
  {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  (M : ℕ → Ω → ℝ)
  (τ : Ω → ℕ∞) :
  (fun ω => MeasureTheory.stoppedValue (fun n ω => (M (n+1) ω - M n ω)^2) τ ω)
    =
  fun ω => (∑ i ∈ Finset.Ico 0 (τ ω).untopA,
    (M (i+1) ω - M i ω)^2) := by
  sorry

-- 62. Stopped process of a finite variation process has finite variation.
lemma stoppedProcess_finiteVariation
  {Ω ι : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → ℝ)
  (τ : Ω → WithTop ι)
  (hFV : ∀ ω, ∃ C, ∀ partition,
    ∑ i in partition, |u (i+1) ω - u i ω| ≤ C) :
  ∀ ω, ∃ C, ∀ partition,
    ∑ i in partition, |MeasureTheory.stoppedProcess u τ (i+1) ω -
                        MeasureTheory.stoppedProcess u τ i ω| ≤ C := by
  sorry

-- 63. Dominated convergence for stopped processes in L¹.
lemma stoppedProcess_L1_tendsto
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (u_n : ℕ → ι → Ω → E)
  (u : ι → Ω → E)
  (τ : Ω → WithTop ι)
  (hconv : ∀ i, (fun ω => u_n · i ω) →ᵐ[μ] (fun ω => u i ω))
  (hbd : ∃ C, ∀ n i, ∀ᵐ ω ∂μ, ‖u_n n i ω‖ ≤ C)
  (hint : ∀ n i, Integrable (u_n n i) μ)
  (hintu : ∀ i, Integrable (u i) μ) :
  ∀ i, Filter.Tendsto (fun n =>
    ∫ ω, MeasureTheory.stoppedProcess (u_n n) τ i ω ∂μ)
    Filter.atTop
    (nhds (∫ ω, MeasureTheory.stoppedProcess u τ i ω ∂μ)) := by
  sorry

-- 64. Stopped value is bounded by supremum of process if paths are bounded.
lemma norm_stoppedValue_le_sup
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (u : ι → Ω → E) (τ : Ω → WithTop ι)
  (C : ℝ)
  (hbd : ∀ i ω, ‖u i ω‖ ≤ C) :
  ∀ ω, ‖MeasureTheory.stoppedValue u τ ω‖ ≤ C := by
  sorry

-- 65. Stopped process is uniformly bounded in Lp if process is.
lemma memLp_stoppedProcess_uniform
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (u : ι → Ω → E) (p : ℝ≥0∞)
  (τ : Ω → WithTop ι)
  (hu : ∀ i, MemLp (u i) p μ) :
  ∀ i, MemLp (MeasureTheory.stoppedProcess u τ i) p μ := by
  sorry

-- 66. Measurability of map (ω, t) ↦ stoppedProcess u τ t ω.
lemma measurable_stoppedProcess_in_prod
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (u : ι → Ω → β)
  (hu : Measurable (fun p : ι × Ω => u p.1 p.2))
  (τ : Ω → WithTop ι) :
  Measurable fun p : ι × Ω => MeasureTheory.stoppedProcess u τ p.1 p.2 := by
  sorry

-- 67. StoppedProcess preserves cadlag property in both time and ω under strong assumptions.
lemma stoppedProcess_cadlag_in_both
  {Ω ι β : Type*} [TopologicalSpace Ω] [LinearOrder ι]
  [TopologicalSpace ι] [OrderTopology ι] [Nonempty ι]
  [MetricSpace β]
  (u : ι → Ω → β)
  (hcad : ∀ ω, Continuous fun t => u t ω)
  (τ : Ω → WithTop ι)
  (hτ : Continuous τ) :
  Continuous fun p : ι × Ω => MeasureTheory.stoppedProcess u τ p.1 p.2 := by
  sorry

-- 68. StoppedValue is invariant under modification of u on {τ = ⊤}.
lemma stoppedValue_eq_of_eq_on_ne_top
  {Ω ι β : Type*} [Nonempty ι]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι)
  (h : ∀ ω, τ ω ≠ ⊤ → ∀ t, u t ω = v t ω) :
  MeasureTheory.stoppedValue u τ = MeasureTheory.stoppedValue v τ := by
  sorry

-- 69. StoppedProcess is invariant under modification on {τ ≤ t}.
lemma stoppedProcess_eq_of_eq_before
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι)
  (h : ∀ ω t, (t : WithTop ι) ≤ τ ω → u t ω = v t ω) :
  MeasureTheory.stoppedProcess u τ = MeasureTheory.stoppedProcess v τ := by
  sorry

-- 70. StoppedProcess equals original process on {t ≤ τ}.
lemma stoppedProcess_eq_on_le
  {Ω ι β : Type*} [LinearOrder ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (t : ι) :
  {ω | (t : WithTop ι) ≤ τ ω}.Pairwise fun x y =>
    MeasureTheory.stoppedProcess u τ t x = u t x := by
  sorry

-- 71. Measurability of the event {τ < σ} for two stopping times.
lemma IsStoppingTime.measurableSet_lt
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  (f : Filtration ι m) (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hσ : MeasureTheory.IsStoppingTime f σ) :
  MeasurableSet[hτ.measurableSpace ⊓ hσ.measurableSpace] {ω | τ ω < σ ω} := by
  sorry

-- 72. For countable-valued stopping time, its range is countable.
lemma IsStoppingTime.countable_range
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [Countable ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ) :
  (Set.range τ).Countable := by
  sorry

-- 73. Measurability of τ with respect to any σ-algebra containing its stopping σ-algebra.
lemma IsStoppingTime.measurable_of_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  {m' : MeasurableSpace Ω} (hle : hτ.measurableSpace ≤ m') :
  @Measurable Ω (WithTop ι) m' _ τ := by
  sorry

-- 74. If τ is bounded by i, then its σ-algebra is below f i.
lemma IsStoppingTime.measurableSpace_le_filtration
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (i : ι) (hbd : ∀ ω, τ ω ≤ i) :
  hτ.measurableSpace ≤ f i := by
  sorry

-- 75. Optional sampling for bounded stopping times of continuous-time martingales.
lemma martingale_stoppedProcess
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (hu : MeasureTheory.Martingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  MeasureTheory.Martingale (MeasureTheory.stoppedProcess u τ) filt μ := by
  sorry

-- 76. StoppedProcess is right-continuous in time if u is.
lemma stoppedProcess_rightContinuous
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι] [MetricSpace β]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hRC : ∀ ω, ContinuousAt (fun t => u t ω) (Filter.principal {t | True})) :
  ∀ ω, ContinuousAt (fun t => MeasureTheory.stoppedProcess u τ t ω)
    (Filter.principal {t | True}) := by
  sorry

-- 77. Stopped process preserves left limits.
lemma stoppedProcess_leftLimits
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι] [MetricSpace β]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hLL : ∀ ω t, ∃ l, Filter.Tendsto (fun s => u s ω)
    (Filter.comap id (nhdsWithin t {s | s < t})) (nhds l)) :
  ∀ ω t, ∃ l, Filter.Tendsto (fun s =>
    MeasureTheory.stoppedProcess u τ s ω)
    (Filter.comap id (nhdsWithin t {s | s < t})) (nhds l) := by
  sorry

-- 78. Stopped process at zero equals u 0 (for ℕ-indexed).
lemma stoppedProcess_nat_zero
  {Ω β : Type*}
  (u : ℕ → Ω → β) (τ : Ω → ℕ∞) :
  MeasureTheory.stoppedProcess u τ 0 = u 0 := by
  sorry

-- 79. Stopped process preserves measurability in ω if u is measurable in both variables.
lemma stoppedProcess_measurable_in_ω
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (u : ι → Ω → β)
  (hu : Measurable fun p : ι × Ω => u p.1 p.2)
  (τ : Ω → WithTop ι) (t : ι) :
  Measurable fun ω => MeasureTheory.stoppedProcess u τ t ω := by
  sorry

-- 80. Stopped value is measurable w.r.t. original σ-algebra if τ is bounded by deterministic time.
lemma measurable_stoppedValue_of_bdd
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [Nonempty ι]
  [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  (N : ι) (hbd : ∀ ω, τ ω ≤ N)
  (hu : ∀ i, Measurable (u i)) :
  Measurable (MeasureTheory.stoppedValue u τ) := by
  sorry

-- 81. StoppedProcess is progressively measurable when viewed on the product.
lemma stoppedProcess_progMeasurable_in_prod
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Measurable fun p : ι × Ω =>
    MeasureTheory.stoppedProcess u τ p.1 p.2 := by
  sorry

-- 82. Stopped value is adapted to the filtration generated by τ.
lemma stoppedValue_adapted_stopping_filtration
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι]
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  (hu : MeasureTheory.ProgMeasurable filt u) :
  Adapted (fun _ => hτ.measurableSpace) (fun _ ω => MeasureTheory.stoppedValue u τ ω) := by
  sorry

-- 83. Stopped value is measurable w.r.t. any σ-algebra containing τ's σ-algebra and under which u is progressive.
lemma stoppedValue_measurable_of_le
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι]
  [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {m' : MeasurableSpace Ω} (hle : hτ.measurableSpace ≤ m') :
  @Measurable Ω β m' _ (MeasureTheory.stoppedValue u τ) := by
  sorry

-- 84. Stopped process of a deterministic process is deterministic.
lemma stoppedProcess_det_process
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i _ => u i) τ =
    fun i _ => u (min i (Classical.arbitrary ι)) := by
  sorry

-- 85. If τ₁ ≤ τ₂, then stoppedValue u τ₁ = stoppedValue (stoppedProcess u τ₂) τ₁.
lemma stoppedValue_of_stoppedProcess_le
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ₁ τ₂ : Ω → WithTop ι)
  (h : ∀ ω, τ₁ ω ≤ τ₂ ω) :
  MeasureTheory.stoppedValue u τ₁ =
    MeasureTheory.stoppedValue (MeasureTheory.stoppedProcess u τ₂) τ₁ := by
  sorry

-- 86. If τ is integrable as a random variable, then its σ-algebra is contained in the σ-algebra of integrable sets.
lemma IsStoppingTime.sigmaFinite_of_integrable
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Preorder ι] [SigmaFinite μ]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hint : ∫ ω, (‖(τ ω).untopD (Classical.arbitrary ι)‖ : ℝ) ∂μ < ∞) :
  SigmaFinite (μ.trim hτ.measurableSpace_le) := by
  sorry

-- 87. If τ is bounded a.s., then its σ-algebra is σ-finite w.r.t. μ.
lemma IsStoppingTime.sigmaFinite_of_bounded
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Preorder ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hbd : ∃ N : ι, ∀ᵐ ω ∂μ, τ ω ≤ N) :
  SigmaFinite (μ.trim hτ.measurableSpace_le) := by
  sorry

-- 88. Optional sampling for L²-martingales implies L²-boundedness of stopped values.
lemma memLp2_stoppedValue_martingale
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [FirstCountableTopology ι] [Nonempty ι]
  (filt : Filtration ι m)
  (u : ι → Ω → ℝ)
  (hu : MeasureTheory.Martingale u filt μ)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  MemLp (MeasureTheory.stoppedValue u τ) 2 μ := by
  sorry

-- 89. Stopped process of a martingale has orthogonal increments under certain assumptions.
lemma stoppedProcess_orthogonal_increments
  {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  (M : ℕ → Ω → ℝ)
  (hM : MeasureTheory.Martingale M (Filtration.nat m) μ)
  (τ : Ω → ℕ∞) :
  ∀ n < m, n ≤ m →
    ∫ ω, (MeasureTheory.stoppedProcess M τ m ω -
           MeasureTheory.stoppedProcess M τ n ω) *
           MeasureTheory.stoppedProcess M τ n ω ∂μ = 0 := by
  sorry

-- 90. Stopped process is measurable w.r.t. the product of time Borel and stopping σ-algebra.
lemma measurable_stoppedProcess_prod_stopping
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (filt : Filtration ι m)
  (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Measurable (fun p : ι × Ω =>
    MeasureTheory.stoppedProcess u τ p.1 p.2) := by
  sorry

-- 91. Stopped process is progressively measurable with respect to the minimal right-continuous filtration.
lemma stoppedProcess_progMeasurable_rightCont
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m)
  (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  (hrc : ∀ i, filt i = ⨅ j > i, filt j) :
  MeasureTheory.ProgMeasurable filt (MeasureTheory.stoppedProcess u τ) := by
  sorry

-- 92. Stopped value is the limit of stopped processes at deterministic times shrinking to τ.
lemma stoppedValue_as_limit_of_stoppedProcess
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [FirstCountableTopology ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ : Ω → WithTop ι)
  (t_n : ℕ → ι)
  (hdec : Antitone t_n)
  (hlim : ∀ᵐ ω, Filter.Tendsto (fun n => (t_n n : WithTop ι)) Filter.atTop (nhds (τ ω))) :
  (fun ω => MeasureTheory.stoppedValue u τ ω)
    =ᵐ[MeasureTheory.Measure.dirac (Classical.choice ‹Nonempty Ω›)]
  (fun ω => Filter.lim (Filter.map (fun n => MeasureTheory.stoppedProcess u (fun _ => t_n n) (t_n n) ω) Filter.atTop)) := by
  sorry

-- 93. Stopped value is almost surely equal when τ and σ agree a.e.
lemma stoppedValue_ae_eq_of_ae_eq
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι)
  (h : τ =ᵐ[μ] σ) :
  MeasureTheory.stoppedValue u τ =ᵐ[μ] MeasureTheory.stoppedValue u σ := by
  sorry

-- 94. Stopped process is almost surely equal when τ and σ agree a.e.
lemma stoppedProcess_ae_eq_of_ae_eq
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι)
  (h : τ =ᵐ[μ] σ) :
  MeasureTheory.stoppedProcess u τ =ᵐ[μ] MeasureTheory.stoppedProcess u σ := by
  sorry

-- 95. Stopped process of a nonnegative process is nonnegative.
lemma stoppedProcess_nonneg
  {Ω ι : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → ℝ)
  (τ : Ω → WithTop ι)
  (h : ∀ i ω, 0 ≤ u i ω) :
  ∀ i ω, 0 ≤ MeasureTheory.stoppedProcess u τ i ω := by
  sorry

-- 96. Stopped value of a nonnegative process is nonnegative.
lemma stoppedValue_nonneg
  {Ω ι : Type*} [Nonempty ι]
  (u : ι → Ω → ℝ)
  (τ : Ω → WithTop ι)
  (h : ∀ i ω, 0 ≤ u i ω) :
  ∀ ω, 0 ≤ MeasureTheory.stoppedValue u τ ω := by
  sorry

-- 97. Stopped process preserves order between two processes.
lemma stoppedProcess_mono_process
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  [Preorder β]
  (u v : ι → Ω → β)
  (h : ∀ i ω, u i ω ≤ v i ω)
  (τ : Ω → WithTop ι) :
  ∀ i ω, MeasureTheory.stoppedProcess u τ i ω ≤
          MeasureTheory.stoppedProcess v τ i ω := by
  sorry

-- 98. Stopped value preserves order between two processes.
lemma stoppedValue_mono_process
  {Ω ι β : Type*} [Nonempty ι]
  [Preorder β]
  (u v : ι → Ω → β)
  (h : ∀ i ω, u i ω ≤ v i ω)
  (τ : Ω → WithTop ι) :
  ∀ ω, MeasureTheory.stoppedValue u τ ω ≤
        MeasureTheory.stoppedValue v τ ω := by
  sorry

-- 99. Stopped process at min(τ, σ) equals stopping at τ then at σ.
lemma stoppedProcess_min
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess u (fun ω => min (τ ω) (σ ω))
    =
  MeasureTheory.stoppedProcess (MeasureTheory.stoppedProcess u τ) σ := by
  sorry

-- 100. Stopped value at min(τ, σ) equals stopped value of stopped value.
lemma stoppedValue_min
  {Ω ι β : Type*} [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι) :
  MeasureTheory.stoppedValue u (fun ω => min (τ ω) (σ ω))
    =
  MeasureTheory.stoppedValue (fun i ω => MeasureTheory.stoppedValue u τ ω) σ := by
  sorry