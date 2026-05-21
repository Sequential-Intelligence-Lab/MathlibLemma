import Mathlib

/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/

-- 1. Optional stopping for supermartingales (forward direction)
theorem Supermartingale.expected_stoppedValue_anti
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [SigmaFiniteFiltration μ 𝒢]
    (hf : Supermartingale f 𝒢 μ)
    {τ π : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π)
    (hle : τ ≤ π) {N : ℕ} (hbdd : ∀ ω, π ω ≤ N) :
    μ[stoppedValue f π] ≤ μ[stoppedValue f τ] := by
  sorry

-- 2. Optional stopping equivalence for supermartingales
theorem supermartingale_iff_expected_stoppedValue_anti
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [IsFiniteMeasure μ]
    (hadp : Adapted 𝒢 f) (hint : ∀ i, Integrable (f i) μ) :
    Supermartingale f 𝒢 μ ↔
      ∀ τ π : Ω → ℕ∞,
        IsStoppingTime 𝒢 τ → IsStoppingTime 𝒢 π →
        τ ≤ π → (∃ N : ℕ, ∀ x, π x ≤ N) →
        μ[stoppedValue f π] ≤ μ[stoppedValue f τ] := by
  sorry

-- 3. Stopped process of a supermartingale is a supermartingale
protected theorem Supermartingale.stoppedProcess
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [IsFiniteMeasure μ]
    (h : Supermartingale f 𝒢 μ) {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    Supermartingale (stoppedProcess f τ) 𝒢 μ := by
  sorry

-- 4. Optional stopping for martingales in expectation form
theorem Martingale.expected_stoppedValue_eq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [SigmaFiniteFiltration μ 𝒢]
    (hf : Martingale f 𝒢 μ) {τ π : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π)
    (hle : τ ≤ π) {N : ℕ} (hbdd : ∀ ω, π ω ≤ N) :
    μ[stoppedValue f τ] = μ[stoppedValue f π] := by
  sorry

-- 5. Optional stopping if τ = π almost everywhere
theorem Submartingale.expected_stoppedValue_mono_of_ae_le
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [SigmaFiniteFiltration μ 𝒢]
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    {τ π : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π)
    (hle : τ ≤ π) (h_ae : ∀ᵐ ω ∂μ, τ ω = π ω)
    {N : ℕ} (hbdd : ∀ ω, π ω ≤ N) :
    μ[stoppedValue f τ] = μ[stoppedValue f π] := by
  sorry

-- 6. Optional stopping for bounded differences martingales with unbounded τ but integrable
theorem Martingale.expected_stoppedValue_eq_of_integrable_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hint_stopped : Integrable (stoppedValue f τ) μ) :
    μ[stoppedValue f τ] = μ[f 0] := by
  sorry

-- 7. Stopped process of a martingale is a martingale
protected theorem Martingale.stoppedProcess
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [IsFiniteMeasure μ]
    (h : Martingale f 𝒢 μ) {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    Martingale (stoppedProcess f τ) 𝒢 μ := by
  sorry

-- 8. Inequality version of Doob maximal for supermartingales (reverse inequality)
theorem maximal_ineq_supermartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hsub : Supermartingale f 𝒢 μ)
    (hnonneg : ∀ n, 0 ≤ f n) {ε : ℝ≥0} (n : ℕ) :
    ENNReal.ofReal
      (∫ ω in {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one
          (fun k => f k ω)}, f n ω ∂μ) ≤
      ε • μ {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => f k ω)} := by
  sorry

-- 9. L¹-boundedness of stopped submartingale at bounded stopping time
theorem Submartingale.integrable_stoppedValue_of_bdd_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry

-- 10. Expected stopped value bounded by supremum of expectations for submartingale
theorem Submartingale.expected_stoppedValue_le_sup
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ] ≤ (Finset.range (N + 1)).sup
      (fun n => μ[f n]) := by
  sorry

-- 11. Hitting time is ≤ first exit time between two thresholds
theorem hittingBtwn_le_hitting
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {A : Set ℝ} {m n : ℕ} :
    (∀ ω k, m ≤ k → k ≤ n → f k ω ∈ A → hittingBtwn f A m n ω ≤ k) := by
  sorry

-- 12. Adaptedness of stopped process for general discrete index type
theorem Adapted.stoppedProcess_of_discrete'
    {ι Ω : Type*} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ι m0} {f : ι → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {τ : Ω → ι}
    (hτ : IsStoppingTime 𝒢 (fun ω => (τ ω : ιᵒᵈ))) :
    Adapted 𝒢 (stoppedProcess f τ) := by
  sorry

-- 13. Stopped process preserves non-negativity
theorem stoppedProcess_nonneg
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (h0 : ∀ n, 0 ≤ f n) {τ : Ω → ℕ∞} :
    ∀ n, 0 ≤ stoppedProcess f τ n := by
  sorry

-- 14. Lᵖ maximal inequality from Doob for p > 1 (statement only)
theorem maximal_ineq_Lp_norm
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n, 0 ≤ f n) {p : ℝ} (hp : 1 < p) (n : ℕ) :
    ∫ ω, ((Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω)) ^ p ∂μ ≤
    ((p / (p - 1)) ^ p) * ∫ ω, (f n ω) ^ p ∂μ := by
  sorry

-- 15. Optional sampling for conditional expectations (bounded stopping times)
theorem condexp_stoppedValue_eq_condexp_final
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : Ω → ℝ} (hf : Integrable f μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue (fun n ω => 𝒢 n.condexpL1 μ f) τ] =
      μ[(𝒢 N).condexpL1 μ f] := by
  sorry

-- 16. Inequality for supremum process of submartingale
theorem Submartingale.integrable_sup_process
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n, 0 ≤ f n) (n : ℕ) :
    Integrable
      (fun ω => (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => f k ω)) μ := by
  sorry

-- 17. Convergence of stopped martingale with increasing bounded stopping times
theorem Martingale.ae_convergent_stopped_of_mono_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hM : Martingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ_stop : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hbdd : ∀ ω, ∃ N, ∀ n, τ n ω ≤ N) :
    ∃ g, (∀ n, (stoppedValue f (τ n)) ⟶ g in Measure.ae μ) := by
  sorry

-- 18. Boundedness in L¹ of a uniformly bounded submartingale
theorem Submartingale.uniform_integrable_of_bdd_by
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hbound : ∃ C, ∀ n ω, |f n ω| ≤ C) :
    UniformIntegrable fun n => f n := by
  sorry

-- 19. Stopped process preserves adaptedness for continuous time filtration mocked as ℕ
theorem Adapted.stoppedProcess_le_of_mono_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {τ : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ)
    (hmono : ∀ n ω, (τ ω).toNat ≤ n → stoppedProcess f τ n ω = f n ω) :
    Adapted 𝒢 (stoppedProcess f τ) := by
  sorry

-- 20. Hitting time measurability as random variable into ℕ∞
theorem measurable_hittingBtwn
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {A : Set ℝ}
    (hA : MeasurableSet A) {m n : ℕ} :
    Measurable (fun ω => (hittingBtwn f A m n ω : ℕ∞)) := by
  sorry

-- 21. Expected difference at stopping times for martingale is zero
theorem Martingale.expected_diff_stopped_eq_zero
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Martingale f 𝒢 μ)
    {τ π : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π)
    (hle : τ ≤ π) {N : ℕ} (hbdd : ∀ ω, π ω ≤ N) :
    μ[stoppedValue f π - stoppedValue f τ] = 0 := by
  sorry

-- 22. Conditional expectation of stopped martingale at bounded stopping equals initial
theorem Martingale.condexp_stopped_eq_initial
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    (𝒢 0).condexpL1 μ (stoppedValue f τ) =ᵐ[μ]
      (𝒢 0).condexpL1 μ (f 0) := by
  sorry

-- 23. Stopped submartingale at deterministic time equals original
theorem Submartingale.stoppedValue_const_eq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ) (n : ℕ) :
    stoppedValue f (fun _ => (n : ℕ∞)) = f n := by
  sorry

-- 24. Nonnegativity of expected stopped value if process is nonnegative
theorem Submartingale.expected_stoppedValue_nonneg
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    (h0 : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    0 ≤ μ[stoppedValue f τ] := by
  sorry

-- 25. Stopped process measurable with respect to max filtration index
theorem stoppedProcess_measurable_at_le
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (n : ℕ) :
    Measurable[𝒢 n] (stoppedProcess f τ n) := by
  sorry

-- 26. Stopped process agrees with process after stopping (absorbing)
theorem stoppedProcess_absorbing
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {τ : Ω → ℕ∞} (n : ℕ) :
    ∀ ω, (τ ω).toNat ≤ n →
      stoppedProcess f τ (n+1) ω = stoppedProcess f τ n ω := by
  sorry

-- 27. Submartingale property under truncation in time
theorem Submartingale.truncate
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    (N : ℕ) :
    Submartingale (fun n ω => f (min n N) ω) 𝒢 μ := by
  sorry

-- 28. Martingale property under truncation in time
theorem Martingale.truncate
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ)
    (N : ℕ) :
    Martingale (fun n ω => f (min n N) ω) 𝒢 μ := by
  sorry

-- 29. Supermartingale property under truncation in time
theorem Supermartingale.truncate
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ)
    (N : ℕ) :
    Supermartingale (fun n ω => f (min n N) ω) 𝒢 μ := by
  sorry

-- 30. Doob decomposition: submartingale as martingale + predictable increasing process (statement)
theorem exists_martingale_compensator_submartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) :
    ∃ (M A : ℕ → Ω → ℝ),
      Martingale M 𝒢 μ ∧
      (∀ n ω, 0 ≤ A (n+1) ω - A n ω) ∧
      (∀ n, Measurable[𝒢 n] (A (n+1))) ∧
      (∀ n ω, f n ω = M n ω + A n ω) := by
  sorry

-- 31. Optional stopping theorem for nonnegative supermartingale with increasing bounded τ
theorem Supermartingale.expected_stoppedValue_le_initial_of_nonneg
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ] ≤ μ[f 0] := by
  sorry

-- 32. Maximal inequality for truncated submartingale
theorem maximal_ineq_truncate
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ) (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {ε : ℝ≥0} (n N : ℕ) (hle : n ≤ N) :
    ε • μ {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => f (min k N) ω)} ≤
    ENNReal.ofReal
      (∫ ω in {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => f (min k N) ω)}, f (min n N) ω ∂μ) := by
  sorry

-- 33. Bounded convergence for stopped nonnegative submartingale
theorem Submartingale.tendsto_expected_stopped_of_increasing_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ) (hnonneg : ∀ n ω, 0 ≤ f n ω)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hbdd : ∀ ω, ∃ N, ∀ n, τ n ω ≤ N) :
    ∃ g, (μ[stoppedValue f (τ n)] ⟶ g) := by
  sorry

-- 34. Stopped process of L²-bounded martingale is L²-bounded
theorem Martingale.L2bounded_stopped_of_L2bounded
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hM : Martingale f 𝒢 μ)
    (hL2 : ∀ n, Integrable (fun ω => (f n ω)^2) μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (fun ω => (stoppedValue f τ ω)^2) μ := by
  sorry

-- 35. Relation between stopped process and hitting time for set A
theorem stoppedValue_eq_value_at_hittingBtwn_on_event
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {A : Set ℝ} {m n : ℕ}
    (ω : Ω)
    (hmem : ∃ k, m ≤ k ∧ k ≤ n ∧ f k ω ∈ A) :
    stoppedValue f (fun ω => (hittingBtwn f A m n ω : ℕ)) ω =
      f (hittingBtwn f A m n ω) ω := by
  sorry

-- 36. Monotonicity of stopped values with respect to τ
theorem stoppedValue_mono_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {τ π : Ω → ℕ∞}
    (hle : τ ≤ π) (hne_top : ∀ ω, π ω ≠ ⊤) :
    ∀ ω, stoppedValue f τ ω ≤ stoppedValue f π ω := by
  sorry

-- 37. Continuity from above for expectations of stopped submartingale
theorem Submartingale.tendsto_expected_stopped_of_decreasing_bounded
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ (n+1) ω ≤ τ n ω)
    (hbdd : ∃ N, ∀ n ω, τ n ω ≤ N) :
    ∃ g, (μ[stoppedValue f (τ n)] ⟶ g) := by
  sorry

-- 38. Expected maximum of martingale bounded by L¹ norm at final time
theorem Martingale.expected_sup_le_L1
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ) (n : ℕ) :
    μ[(fun ω => (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => |f k ω|))] ≤
      CauchySchwarz.C * μ[|f n|] := by
  sorry

-- 39. Optional stopping for squared-integrable martingale in L²
theorem Martingale.L2_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hL2 : ∀ n, Integrable (fun ω => (f n ω)^2) μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    ∫ ω, (stoppedValue f τ ω)^2 ∂μ ≤ ∫ ω, (f N ω)^2 ∂μ := by
  sorry

-- 40. Boundedness of stopped process supremum in probability
theorem Submartingale.prob_sup_stopped_le_prob_sup_final
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N)
    {ε : ℝ} (hε : 0 < ε) :
    μ {ω | ∃ k ≤ τ ω, f k ω ≥ ε} ≤ μ {ω | ∃ k ≤ N, f k ω ≥ ε} := by
  sorry

-- 41. Stopping time of hitting a closed set is a stopping time
theorem hitting_closed_isStoppingTime
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {C : Set ℝ} (hC : IsClosed C) :
    IsStoppingTime 𝒢 (fun ω => (hitting f C 0 : ℕ∞)) := by
  sorry

-- 42. Dominated convergence under stopping times
theorem ae_tendsto_stoppedValue_of_ae_tendsto
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} {g : Ω → ℝ}
    (hf_tendsto : ∀ᵐ ω ∂μ, Filter.Tendsto (fun n => f n ω) Filter.atTop (nhds (g ω)))
    (τ : Ω → ℕ∞) :
    ∀ᵐ ω ∂μ, Filter.Tendsto (fun n => stoppedValue f (fun _ => (n : ℕ∞)) ω)
      Filter.atTop (nhds (g ω)) := by
  sorry

-- 43. Optional sampling for bounded predictable processes (statement)
theorem predictable_integral_stopped_eq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0}
    {H : ℕ → Ω → ℝ} (hpred : Predictable 𝒢 H)
    {M : ℕ → Ω → ℝ} (hM : Martingale M 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[∑ k in Finset.range (N+1), H k * (M (k+1) - M k)] =
      μ[∑ k in Finset.range (N+1),
          H k * (stoppedValue M (fun ω => (k+1 : ℕ∞)) ω -
                stoppedValue M (fun ω => (k : ℕ∞)) ω)] := by
  sorry

-- 44. Expected value of maximum of a stopped martingale is finite
theorem Martingale.integrable_sup_stopped
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (h0 : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (fun ω =>
      (Finset.range (N+1)).sup'
        Finset.nonempty_range_add_one (fun k => stoppedValue f τ ω)) μ := by
  sorry

-- 45. Submartingale property of absolute value of martingale
theorem Martingale.abs_submartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ) :
    Submartingale (fun n ω => |f n ω|) 𝒢 μ := by
  sorry

-- 46. Stopped value independent of extension of filtration after bound
theorem stoppedValue_eq_stoppedValue_on_restricted_filtration
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 𝒢' : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hcompat : ∀ n, 𝒢 n = 𝒢' n)
    {τ : Ω → ℕ∞} :
    stoppedValue f τ = stoppedValue f τ := by
  sorry

-- 47. Tail σ-algebra of stopped martingale is trivial under some conditions (statement)
theorem Martingale.tail_sigmaAlgebra_trivial_of_uniform_integrable
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f) :
    IsTrivial (⋂ n, 𝒢 n) μ := by
  sorry

-- 48. Optional stopping for bounded supermartingale with bounded τ
theorem Supermartingale.expected_stoppedValue_le_expected_at_bound
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Supermartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ] ≥ μ[f N] := by
  sorry

-- 49. Convergence in L¹ of stopped martingale under uniform integrability (statement)
theorem Martingale.L1_convergence_stopped_of_UI
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hbdd : ∀ ω, (τ n ω) ⟶ ⊤) :
    ∃ g, (fun n => stoppedValue f (τ n)) →L[MeasureTheory.L1 μ] g := by
  sorry

-- 50. Independence preserved by stopping time for independent increments process (statement)
theorem independent_increments_stopped_preserved
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {X : ℕ → Ω → ℝ}
    (hindep : ∀ m n, m < n → Independent (fun ω => X m ω) (fun ω => X n ω))
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    ∀ n, Independent (fun ω => stoppedValue X τ ω) (fun ω => X n ω) := by
  sorry

-- 51. Monotonicity of expected maximum with index n
theorem expected_sup_mono_in_n
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hnonneg : ∀ n ω, 0 ≤ f n ω) :
    Monotone (fun n => μ[(fun ω => (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω))]) := by
  sorry

-- 52. Doob's inequality for negative submartingale via absolute value
theorem maximal_ineq_abs
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    {ε : ℝ≥0} (n : ℕ) :
    ε • μ {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => |f k ω|)} ≤
    ENNReal.ofReal
      (∫ ω in {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => |f k ω|)}, |f n ω| ∂μ) := by
  sorry

-- 53. Hitting time larger than deterministic index implies no hit before
theorem hittingBtwn_gt_iff_not_mem_before
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} {ω : Ω} {k : ℕ} :
    (k < hittingBtwn f A m n ω) ↔ ∀ j, m ≤ j → j ≤ k → f j ω ∉ A := by
  sorry

-- 54. Stopping time of hitting a Borel set for right-continuous adapted process (discrete mock)
theorem hittingBtwn_isStoppingTime_of_measurableSet
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {A : Set ℝ}
    (hA : MeasurableSet A) {m n : ℕ} :
    IsStoppingTime 𝒢 (fun ω => (hittingBtwn f A m n ω : ℕ∞)) := by
  sorry

-- 55. Optional stopping for product of bounded predictable process and martingale (statement)
theorem predictable_mul_martingale_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0}
    {H : ℕ → Ω → ℝ} (hpred : Predictable 𝒢 H)
    {M : ℕ → Ω → ℝ} (hM : Martingale M 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[(∑ k in Finset.range (N+1), H k * (M (k+1) - M k))] =
      0 := by
  sorry

-- 56. `stoppedProcess` preserves measurability as a function (curried)
theorem measurable_stoppedProcess_in_ω
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {τ : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) :
    Measurable (fun ω => (stoppedProcess f τ) (τ ω).toNat ω) := by
  sorry

-- 57. Integrability of stopped process at each deterministic time
theorem Submartingale.integrable_stoppedProcess_at
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (n : ℕ) :
    Integrable (stoppedProcess f τ n) μ := by
  sorry

-- 58. Optional sampling for supermartingale with decreasing stopping times
theorem Supermartingale.expected_stoppedValue_mono_decreasing_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Supermartingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ (n+1) ω ≤ τ n ω)
    (hbdd : ∃ N, ∀ n ω, τ n ω ≤ N) :
    Monotone (fun n => μ[stoppedValue f (τ n)]) := by
  sorry

-- 59. Expected stoppedValue monotone in τ for submartingale if τ ≤ π almost surely
theorem Submartingale.expected_stoppedValue_mono_of_ae_le'
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ)
    {τ π : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π)
    (hle_ae : ∀ᵐ ω ∂μ, τ ω ≤ π ω)
    {N : ℕ} (hbdd : ∀ ω, max (τ ω) (π ω) ≤ N) :
    μ[stoppedValue f τ] ≤ μ[stoppedValue f π] := by
  sorry

-- 60. Pathwise inequality for stopped submartingale
theorem Submartingale.pathwise_ineq_at_stopping_le_succ
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    ∀ᵐ ω ∂μ, stoppedValue f τ ω ≤ stoppedValue f (fun ω => (τ ω).map (· + 1)) ω := by
  sorry

-- 61. Equality of stopped processes for almost surely equal stopping times
theorem stoppedProcess_congr_ae_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {τ π : Ω → ℕ∞}
    (h_ae : ∀ᵐ ω ∂(MeasureTheory.Measure.ofMeasurableSpace m0), τ ω = π ω) :
    stoppedProcess f τ = stoppedProcess f π := by
  sorry

-- 62. Convergence of stopped process to original martingale as τ→∞
theorem Martingale.ae_tendsto_stopped_to_process
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hlim : ∀ ω, (fun n => τ n ω) ⟶ ⊤) :
    ∀ n, (fun k ω => stoppedProcess f (τ k) n ω) ⟶ f n in Measure.ae μ := by
  sorry

-- 63. Inequality for expected positive part of maximum of submartingale
theorem Submartingale.expected_pos_sup_le
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    (n : ℕ) :
    μ[(fun ω => max (Finset.range (n+1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω) 0)] ≤
    μ[(fun ω => max (f n ω) 0)] := by
  sorry

-- 64. Optional stopping under uniform integrability without boundedness (statement)
theorem Martingale.expected_stoppedValue_eq_initial_of_UI
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    μ[stoppedValue f τ] = μ[f 0] := by
  sorry

-- 65. Uniform integrability of stopped martingale if original is UI
theorem UniformIntegrable.stoppedProcess_martingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    UniformIntegrable (stoppedProcess f τ) := by
  sorry

-- 66. Equality of expectations of stopped martingale for nested bounded stopping times
theorem Martingale.expected_stoppedValue_eq_of_le_and_bounded
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    {τ π : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ)
    (hπ : IsStoppingTime 𝒢 π)
    (hle : τ ≤ π)
    {N : ℕ} (hbdd : ∀ ω, π ω ≤ N) :
    μ[stoppedValue f τ] = μ[stoppedValue f π] := by
  sorry

-- 67. Strong Markov property for discrete-time Markov chain stopped at stopping time (statement)
theorem markov_chain_strong_markov_stopped
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {X : ℕ → Ω → ℝ} (hMC : True) -- placeholder for Markov chain structure
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    True := by
  sorry

-- 68. Doob’s upcrossing inequality (statement)
theorem doob_upcrossing_ineq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    {a b : ℝ} (hab : a < b) (N : ℕ) :
    μ[(fun ω => upcrossings f a b N ω : ℝ)] ≤
      (1 / (b - a)) * μ[(fun ω => max (f N ω - a) 0)] := by
  sorry

-- 69. Maximal inequality in probability (Kolmogorov inequality style)
theorem maximal_ineq_probability_version
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hL2 : ∀ n, Integrable (fun ω => (f n ω)^2) μ)
    (ε : ℝ) (hε : 0 < ε) (n : ℕ) :
    μ {ω | (Finset.range (n+1)).sup'
        Finset.nonempty_range_add_one (fun k => |f k ω|) ≥ ε} ≤
      (1 / ε^2) * ∫ ω, (f n ω)^2 ∂μ := by
  sorry

-- 70. Stopping time of minimum of two stopping times
theorem isStoppingTime_min'
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {τ π : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π) :
    IsStoppingTime 𝒢 (fun ω => min (τ ω) (π ω)) := by
  sorry

-- 71. Stopping time of maximum of two stopping times
theorem isStoppingTime_max'
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {τ π : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π) :
    IsStoppingTime 𝒢 (fun ω => max (τ ω) (π ω)) := by
  sorry

-- 72. Bounds on expected overshoot of stopping time for bounded submartingale (statement)
theorem Submartingale.expected_overshoot_bound
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hbound : ∃ C, ∀ n ω, |f n ω| ≤ C)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    ∃ K, μ[(fun ω => |f (τ ω).toNat ω|)] ≤ K := by
  sorry

-- 73. Inequality of hitting times for nested sets
theorem hittingBtwn_mono_in_set
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A B : Set ℝ}
    (hAB : A ⊆ B) {m n : ℕ} :
    ∀ ω, (hittingBtwn f B m n ω : ℕ) ≤ hittingBtwn f A m n ω := by
  sorry

-- 74. HittingBtwn ≤ n or equals ∞
theorem hittingBtwn_le_or_top
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} :
    ∀ ω, (hittingBtwn f A m n ω : ℕ) ≤ n := by
  sorry

-- 75. Expectation of stopped value bounded by supremum of expectations for supermartingale
theorem Supermartingale.expected_stoppedValue_ge_inf
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Supermartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ] ≥
      (Finset.range (N+1)).inf (fun n => μ[f n]) := by
  sorry

-- 76. Minimality of hittingBtwn: any earlier time is not in set
theorem hittingBtwn_minimal
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} {ω : Ω} :
    ∀ j, m ≤ j → j < hittingBtwn f A m n ω → f j ω ∉ A := by
  sorry

-- 77. HittingBtwn equal to m if starting in A
theorem hittingBtwn_eq_m_if_mem
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} {ω : Ω}
    (hmem : f m ω ∈ A) :
    hittingBtwn f A m n ω = m := by
  sorry

-- 78. Martingale property for compensated Poisson process (statement)
theorem compensated_poisson_is_martingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {N : ℕ → Ω → ℕ} (hPoi : True) :
    Martingale (fun n ω => (N n ω : ℝ) - n) 𝒢 μ := by
  sorry

-- 79. Optional stopping for compensated Poisson martingale (statement)
theorem compensated_poisson_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0}
    {N : ℕ → Ω → ℕ} (hPoi : True)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N0 : ℕ} (hbdd : ∀ ω, τ ω ≤ N0) :
    μ[stoppedValue (fun n ω => (N n ω : ℝ) - n) τ] = 0 := by
  sorry

-- 80. Optional stopping for Brownian motion (discrete approximation) (statement)
theorem brownian_discrete_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0}
    {B : ℕ → Ω → ℝ} (hBr : True)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue B τ] = 0 := by
  sorry

-- 81. Almost sure finiteness of hitting time for bounded submartingale (statement)
theorem ae_finite_hittingBtwn_of_submartingale_bdd
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hbound : ∃ C, ∀ n ω, |f n ω| ≤ C)
    {A : Set ℝ} (hA : A.Nonempty)
    {m n : ℕ} :
    (Measure.ae μ) (fun ω => (hittingBtwn f A m n ω : ℕ) ≤ n) := by
  sorry

-- 82. Optional stopping for bounded harmonic function on Markov chain (statement)
theorem harmonic_markov_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ℕ → Ω → ℝ}
    (hMC : True) {h : ℝ → ℝ}
    (hharm : True) -- placeholder
    {τ : Ω → ℕ∞} {π : Ω → ℕ∞} :
    True := by
  sorry

-- 83. Expected stopped value bounded by maximal function L¹ norm (statement)
theorem Submartingale.expected_stopped_le_maximal_L1
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ] ≤
      μ[(fun ω => (Finset.range (N+1)).sup'
        Finset.nonempty_range_add_one (fun k => f k ω))] := by
  sorry

-- 84. Lᵖ boundedness of maximal function of submartingale (statement)
theorem Submartingale.maximal_Lp_bound
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {p : ℝ} (hp : 1 < p) (n : ℕ) :
    ∫ ω, ((Finset.range (n+1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω)) ^ p ∂μ <
      ∞ := by
  sorry

-- 85. Submartingale inequality for downcrossings (statement)
theorem doob_downcrossing_ineq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    {a b : ℝ} (hab : a < b) (N : ℕ) :
    μ[(fun ω => downcrossings f a b N ω : ℝ)] ≤
      (1 / (b - a)) * μ[(fun ω => max (b - f N ω) 0)] := by
  sorry

-- 86. Optional stopping for martingale at minimum of deterministic and random time
theorem Martingale.optional_stopping_min_det_random
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (N : ℕ) :
    μ[stoppedValue f (fun ω => min (τ ω) (N : ℕ∞))] = μ[f 0] := by
  sorry

-- 87. Time-changed martingale into new filtration is martingale (statement)
theorem Martingale.time_changed_is_martingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω) :
    Martingale (fun n ω => f (τ n ω).toNat ω) 𝒢 μ := by
  sorry

-- 88. Optional stopping uniform bound with exponential moments (Azuma-Hoeffding style statement)
theorem Martingale.azuma_hoeffding_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hbounded_diff : ∀ n ω, |f (n+1) ω - f n ω| ≤ 1)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ {ω | |stoppedValue f τ ω - f 0 ω| ≥ t} ≤
      2 * Real.exp (-t^2 / (2 * N)) := by
  sorry

-- 89. Optional stopping under bounded increments and unbounded τ (statement)
theorem Martingale.optional_stopping_bounded_increments
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hbounded_diff : ∀ n ω, |f (n+1) ω - f n ω| ≤ C)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hfin : ∀ᵐ ω ∂μ, τ ω < ⊤) :
    μ[stoppedValue f τ] = μ[f 0] := by
  sorry

-- 90. Integrability of supremum of stopped submartingale (statement)
theorem Submartingale.integrable_sup_stopped
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (fun ω =>
      (Finset.range (N+1)).sup'
        Finset.nonempty_range_add_one (fun k => stoppedValue f τ ω)) μ := by
  sorry

-- 91. Jensen inequality at stopping times for convex functions (statement)
theorem Submartingale.jensen_at_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {φ : ℝ → ℝ} (hconv : ConvexOn ℝ Set.univ φ)
    (hsub : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[fun ω => φ (stoppedValue f τ ω)] ≥ φ (μ[stoppedValue f τ]) := by
  sorry

-- 92. Optional stopping for nonnegative supermartingale implies decreasing expectations
theorem Supermartingale.expected_mono_in_n
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Supermartingale f 𝒢 μ) :
    Antitone (fun n => μ[f n]) := by
  sorry

-- 93. Optional sampling for difference of submartingales (statement)
theorem optional_stopping_for_difference_submartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f g : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ)
    (hg : Supermartingale g 𝒢 μ)
    {τ π : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hπ : IsStoppingTime 𝒢 π)
    (hle : τ ≤ π)
    {N : ℕ} (hbdd : ∀ ω, π ω ≤ N) :
    μ[stoppedValue f τ - stoppedValue g τ] ≤
      μ[stoppedValue f π - stoppedValue g π] := by
  sorry

-- 94. Strong law via martingale convergence (statement)
theorem Martingale.strong_law_via_convergence
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    (hVarBound : ∀ n, ∫ ω, (f n ω)^2 ∂μ ≤ C) :
    ∃ g, f ⟶ g in Measure.ae μ := by
  sorry

-- 95. Optional stopping for stopped sum of independent variables (statement)
theorem sum_independent_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {X : ℕ → Ω → ℝ}
    (hindep : ∀ m n, m < n → Independent (fun ω => X m ω) (fun ω => X n ω))
    (hzero : ∀ n, μ[X n] = 0)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime (⟨fun n => by infer_instance⟩) τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[(fun ω => ∑ k in Finset.range (τ ω).toNat, X k ω)] = 0 := by
  sorry

-- 96. Doob’s decomposition unique up to indistinguishability (statement)
theorem doob_decomposition_unique
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {M₁ M₂ A₁ A₂ : ℕ → Ω → ℝ}
    (hdec₁ : True) (hdec₂ : True) :
    (∀ n, (M₁ n + A₁ n) =ᵐ[μ] (M₂ n + A₂ n)) →
      (∀ n, M₁ n =ᵐ[μ] M₂ n) ∧ (∀ n, A₁ n =ᵐ[μ] A₂ n) := by
  sorry

-- 97. Optional stopping for continuous-time approximation (step processes) (statement)
theorem optional_stopping_step_process
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {f : ℕ → Ω → ℝ}
    {τ : Ω → ℕ∞} :
    True := by
  sorry

-- 98. Markov inequality applied to maximal function of submartingale
theorem markov_ineq_maximal_submartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ) (hnonneg : ∀ n ω, 0 ≤ f n ω)
    (ε : ℝ) (hε : 0 < ε) (n : ℕ) :
    μ {ω | (Finset.range (n+1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω) ≥ ε} ≤
      (1 / ε) * μ[(fun ω => f n ω)] := by
  sorry

-- 99. Expected supremum of stopped martingale bounded by expected supremum at deterministic time
theorem Martingale.expected_sup_stopped_le_sup_det
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[(fun ω => (Finset.range (N+1)).sup'
      Finset.nonempty_range_add_one (fun k => stoppedValue f τ ω))] ≤
    μ[(fun ω => (Finset.range (N+1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω))] := by
  sorry

-- 100. Submartingale inequality for terminal time determined by hitting time (statement)
theorem Submartingale.ineq_at_hitting_time
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    {A : Set ℝ} (hA : MeasurableSet A)
    {m n : ℕ}
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hbdd : ∀ ω, τ ω ≤ n) :
    μ[stoppedValue f τ] ≤ μ[f n] := by
  sorry