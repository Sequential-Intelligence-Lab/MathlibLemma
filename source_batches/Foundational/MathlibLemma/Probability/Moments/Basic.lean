import Mathlib

/-! ### Brainstormed lemmas about `moment` -/

lemma moment_nonneg_of_nonneg {Ω : Type*} {m : MeasurableSpace Ω} {X : Ω → ℝ} {p : ℕ}
    {μ : Measure Ω} (hX : 0 ≤ᵐ[μ] X) (hp : Even p) :
    0 ≤ ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_mono_of_nonneg {Ω : Type*} {m : MeasurableSpace Ω} {X Y : Ω → ℝ} {p : ℕ}
    {μ : Measure Ω} (hXY : X ≤ᵐ[μ] Y) (hp : Even p) :
    ProbabilityTheory.moment X p μ ≤ ProbabilityTheory.moment Y p μ := by
  sorry

lemma moment_congr_ae {Ω : Type*} {m : MeasurableSpace Ω} {X Y : Ω → ℝ}
    {p : ℕ} {μ : Measure Ω} (hXY : X =ᵐ[μ] Y) :
    ProbabilityTheory.moment X p μ = ProbabilityTheory.moment Y p μ := by
  sorry

lemma moment_add_measure'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ ν : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hμ : Integrable (fun ω ↦ X ω ^ p) μ)
    (hν : Integrable (fun ω ↦ X ω ^ p) ν) :
    ProbabilityTheory.moment X p (μ + ν) =
      ProbabilityTheory.moment X p μ + ProbabilityTheory.moment X p ν := by
  sorry

lemma moment_smul_measure'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} (c : ℝ≥0∞) {X : Ω → ℝ} {p : ℕ} :
    ProbabilityTheory.moment X p (c • μ) = c.toReal * ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_map
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {Y : Ω' → Ω} {X : Ω → ℝ} {p : ℕ}
    (hY : AEMeasurable Y μ)
    (hX : AEStronglyMeasurable (fun ω ↦ (X ω) ^ p) (μ.map Y)) :
    ProbabilityTheory.moment X p (μ.map Y) =
      ProbabilityTheory.moment (X ∘ Y) p μ := by
  sorry

lemma moment_id_map
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hX : AEMeasurable X μ) :
    ProbabilityTheory.moment id p (μ.map X) =
      ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_zero_of_not_integrable
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hX : ¬ Integrable (fun ω ↦ X ω ^ p) μ) :
    ProbabilityTheory.moment X p μ = 0 := by
  sorry

lemma moment_add_const
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun ω ↦ X ω + c) p μ =
      μ[fun ω ↦ (X ω + c) ^ p] := by
  -- essentially restates the definition but in a convenient form
  sorry

lemma moment_const_add
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun ω ↦ c + X ω) p μ =
      μ[fun ω ↦ (c + X ω) ^ p] := by
  sorry

lemma moment_neg
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ} :
    ProbabilityTheory.moment (-X) p μ = μ[fun ω ↦ (-X ω) ^ p] := by
  sorry

lemma moment_neg_even
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ} (hp : Even p) :
    ProbabilityTheory.moment (-X) p μ = ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_neg_odd
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ} (hp : Odd p) :
    ProbabilityTheory.moment (-X) p μ = - ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_smul_left
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (a : ℝ) {X : Ω → ℝ} {p : ℕ} :
    ProbabilityTheory.moment (a • X) p μ =
      μ[fun ω ↦ (a * X ω) ^ p] := by
  sorry

lemma moment_smul_left_abs_even
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (a : ℝ) {X : Ω → ℝ} {p : ℕ} (hp : Even p) :
    ProbabilityTheory.moment (a • X) p μ =
      |a| ^ p * ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_one_prob
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (X : Ω → ℝ) :
    ProbabilityTheory.moment X 1 μ = μ[X] := by
  sorry

lemma moment_two_eq_secondMoment
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) :
    ProbabilityTheory.moment X 2 μ = μ[X ^ 2] := by
  sorry

lemma moment_nonneg_even_of_integrable
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ}
    (hp : Even p) (hX : Integrable (fun ω ↦ X ω ^ p) μ) :
    0 ≤ ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_comp_measurable_equiv
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    (e : MeasurableEquiv Ω Ω') {μ : Measure Ω} {p : ℕ} (X : Ω' → ℝ) :
    ProbabilityTheory.moment (X ∘ e) p μ =
      ProbabilityTheory.moment X p (μ.map e) := by
  sorry

lemma moment_dirac
    {Ω : Type*} [MeasurableSingletonClass Ω] {m : MeasurableSpace Ω}
    {ω : Ω} {p : ℕ} (X : Ω → ℝ) :
    ProbabilityTheory.moment X p (Measure.dirac ω) =
      (X ω) ^ p := by
  sorry

lemma moment_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsProbabilityMeasure μ]
    (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun _ : Ω ↦ c) p μ = c ^ p := by
  sorry

lemma moment_const'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun _ : Ω ↦ c) p μ =
      μ.real Set.univ * c ^ p := by
  sorry

lemma moment_zero_power_zero
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} :
    ProbabilityTheory.moment X 0 μ = μ.real Set.univ := by
  sorry

lemma moment_succ
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (p : ℕ) :
    ProbabilityTheory.moment X (p.succ) μ = μ[fun ω ↦ X ω ^ (p.succ)] := by
  sorry

lemma moment_abs_even
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) {p : ℕ} (hp : Even p) :
    ProbabilityTheory.moment (fun ω ↦ |X ω|) p μ =
      ProbabilityTheory.moment X p μ := by
  sorry

lemma moment_map_identDistrib
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {μ' : Measure Ω'}
    {X : Ω → ℝ} {Y : Ω' → ℝ} {p : ℕ}
    (h : ProbabilityTheory.IdentDistrib X Y μ μ') :
    ProbabilityTheory.moment X p μ =
      ProbabilityTheory.moment Y p μ' := by
  sorry

/-! ### Brainstormed lemmas about `centralMoment` -/

lemma centralMoment_def'
    {Ω : Type*} {m : MeasurableSpace Ω} {X : Ω → ℝ}
    {p : ℕ} {μ : Measure Ω} :
    ProbabilityTheory.centralMoment X p μ =
      μ[fun ω ↦ (X ω - μ[X]) ^ p] := by
  sorry

lemma centralMoment_congr_ae
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X Y : Ω → ℝ} {p : ℕ} {μ : Measure Ω}
    (hXY : X =ᵐ[μ] Y) :
    ProbabilityTheory.centralMoment X p μ =
      ProbabilityTheory.centralMoment Y p μ := by
  sorry

lemma centralMoment_zero_mean
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω}
    (hμ : μ[X] = 0) :
    ProbabilityTheory.centralMoment X p μ =
      ProbabilityTheory.moment X p μ := by
  sorry

lemma centralMoment_two_nonneg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {μ : Measure Ω} :
    0 ≤ ProbabilityTheory.centralMoment X 2 μ := by
  sorry

lemma centralMoment_nonneg_even
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (hp : Even p) :
    0 ≤ ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_map_identDistrib
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {μ' : Measure Ω'}
    {X : Ω → ℝ} {Y : Ω' → ℝ} {p : ℕ}
    (h : ProbabilityTheory.IdentDistrib X Y μ μ') :
    ProbabilityTheory.centralMoment X p μ =
      ProbabilityTheory.centralMoment Y p μ' := by
  sorry

lemma centralMoment_smul_left
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (a : ℝ) :
    ProbabilityTheory.centralMoment (a • X) p μ =
      μ[fun ω ↦ (a * X ω - μ[a • X]) ^ p] := by
  sorry

lemma centralMoment_smul_left_even
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (a : ℝ) (hp : Even p) :
    ProbabilityTheory.centralMoment (a • X) p μ =
      |a| ^ p * ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_zero_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {p : ℕ} {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ] :
    ProbabilityTheory.centralMoment (fun _ : Ω ↦ 0) p μ = 0 := by
  sorry

lemma centralMoment_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {p : ℕ} {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (c : ℝ) :
    ProbabilityTheory.centralMoment (fun _ : Ω ↦ c) p μ = 0 := by
  sorry

lemma centralMoment_two_eq_variance'
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {μ : Measure Ω}
    (hX : AEMeasurable X μ) :
    ProbabilityTheory.centralMoment X 2 μ =
      ProbabilityTheory.variance X μ := by
  sorry

lemma centralMoment_map
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {Y : Ω' → Ω} {X : Ω → ℝ} {p : ℕ}
    (hY : AEMeasurable Y μ)
    (hX : AEStronglyMeasurable X (μ.map Y)) :
    ProbabilityTheory.centralMoment X p (μ.map Y) =
      ProbabilityTheory.centralMoment (X ∘ Y) p μ := by
  sorry

lemma centralMoment_id_map
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hX : AEMeasurable X μ) :
    ProbabilityTheory.centralMoment id p (μ.map X) =
      ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_abs_even
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (hp : Even p) :
    ProbabilityTheory.centralMoment (fun ω ↦ |X ω|) p μ =
      ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_add_const
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (c : ℝ) :
    ProbabilityTheory.centralMoment (fun ω ↦ X ω + c) p μ =
      ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_add_const'
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (c : ℝ) :
    ProbabilityTheory.centralMoment (fun ω ↦ c + X ω) p μ =
      ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_neg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} :
    ProbabilityTheory.centralMoment (-X) p μ =
      ProbabilityTheory.centralMoment X p μ := by
  sorry

lemma centralMoment_dirac
    {Ω : Type*} [MeasurableSingletonClass Ω] {m : MeasurableSpace Ω}
    {ω : Ω} {p : ℕ} (X : Ω → ℝ) :
    ProbabilityTheory.centralMoment X p (Measure.dirac ω) = 0 := by
  sorry

lemma centralMoment_zero_of_not_integrable
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω}
    (hX : ¬ Integrable (fun ω ↦ (X ω - μ[X]) ^ p) μ) :
    ProbabilityTheory.centralMoment X p μ = 0 := by
  sorry

/-! ### Brainstormed lemmas about `mgf` basic properties -/

lemma mgf_integrable_iff
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    (Integrable (fun ω ↦ Real.exp (t * X ω)) μ) ↔
      ProbabilityTheory.mgf X μ t ≠ 0 ∨ μ = 0 := by
  sorry

lemma mgf_eq_integral
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X μ t =
      μ[fun ω ↦ Real.exp (t * X ω)] := by
  sorry

lemma mgf_comp_measurable_equiv
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    (e : MeasurableEquiv Ω Ω') {μ : Measure Ω}
    (X : Ω' → ℝ) (t : ℝ) :
    ProbabilityTheory.mgf (X ∘ e) μ t =
      ProbabilityTheory.mgf X (μ.map e) t := by
  sorry

lemma mgf_nonneg' {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    0 ≤ ProbabilityTheory.mgf X μ t := by
  sorry

lemma mgf_eq_zero_iff_not_integrable
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X μ t = 0 ↔
      ¬ Integrable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry

lemma mgf_pos_iff_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} {t : ℝ} :
    0 < ProbabilityTheory.mgf X μ t ↔
      Integrable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry

lemma mgf_symm_neg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} :
    ProbabilityTheory.mgf (-X) μ = fun t ↦ ProbabilityTheory.mgf X μ (-t) := by
  sorry

lemma mgf_add_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} (c t : ℝ) :
    ProbabilityTheory.mgf (fun ω ↦ X ω + c) μ t =
      Real.exp (t * c) * ProbabilityTheory.mgf X μ t := by
  sorry

lemma mgf_mono_t_nonneg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ}
    {s t : ℝ} (hst : s ≤ t) (hX : 0 ≤ᵐ[μ] X)
    (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h_int_s : Integrable (fun ω ↦ Real.exp (s * X ω)) μ)
    (h_int_t : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.mgf X μ s ≤ ProbabilityTheory.mgf X μ t := by
  sorry

lemma mgf_strict_mono_t
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [NeZero μ]
    {X : Ω → ℝ}
    {s t : ℝ} (hst : s < t)
    (hpos : 0 <ᵐ[μ] X)
    (h_int_s : Integrable (fun ω ↦ Real.exp (s * X ω)) μ)
    (h_int_t : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.mgf X μ s < ProbabilityTheory.mgf X μ t := by
  sorry

lemma mgf_le_of_le
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} {t : ℝ}
    (hXY : X ≤ᵐ[μ] Y) (ht : 0 ≤ t)
    (h_int_X : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (h_int_Y : Integrable (fun ω ↦ Real.exp (t * Y ω)) μ) :
    ProbabilityTheory.mgf X μ t ≤ ProbabilityTheory.mgf Y μ t := by
  sorry

lemma mgf_eq_one_of_zero
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} :
    ProbabilityTheory.mgf X μ 0 = 1 := by
  sorry

lemma mgf_dirac_real
    {x : ℝ} {t : ℝ} :
    ProbabilityTheory.mgf (fun _ : ℝ ↦ x) (Measure.dirac 0) t =
      Real.exp (t * x) := by
  sorry

lemma mgf_dirac_point
    {Ω : Type*} [MeasurableSingletonClass Ω]
    {m : MeasurableSpace Ω} {ω : Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X (Measure.dirac ω) t =
      Real.exp (t * X ω) := by
  sorry

lemma mgf_add_measure_nonneg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ ν : Measure Ω} {X : Ω → ℝ} {t : ℝ}
    (hμ : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hν : Integrable (fun ω ↦ Real.exp (t * X ω)) ν) :
    ProbabilityTheory.mgf X (μ + ν) t =
      ProbabilityTheory.mgf X μ t + ProbabilityTheory.mgf X ν t := by
  sorry

lemma mgf_sum_measure_nonneg
    {Ω ι : Type*} {m : MeasurableSpace Ω}
    {μ : ι → Measure Ω} {X : Ω → ℝ} {t : ℝ}
    (hμ : Integrable (fun ω ↦ Real.exp (t * X ω)) (Measure.sum μ)) :
    ProbabilityTheory.mgf X (Measure.sum μ) t =
      ∑' i, ProbabilityTheory.mgf X (μ i) t := by
  sorry

lemma mgf_smul_measure_nonneg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} (c : ℝ≥0∞) :
    ProbabilityTheory.mgf X (c • μ) t =
      c.toReal * ProbabilityTheory.mgf X μ t := by
  sorry

lemma mgf_of_ae_eq_zero_measure
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ ν : Measure Ω} {X : Ω → ℝ} {t : ℝ}
    (h : μ =ᵐ[ν] 0) :
    ProbabilityTheory.mgf X μ t =
      ProbabilityTheory.mgf X (0 : Measure Ω) t := by
  sorry

lemma mgf_le_exp_mul_moment1
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} {t : ℝ}
    (hX : 0 ≤ᵐ[μ] X) :
    ProbabilityTheory.mgf X μ t ≤
      Real.exp (t * μ[X]) := by
  sorry

/-! ### Brainstormed lemmas about `cgf` -/

lemma cgf_eq_log_mgf
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.cgf X μ t =
      Real.log (ProbabilityTheory.mgf X μ t) := by
  sorry

lemma cgf_zero_of_mgf_one
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ}
    (h : ProbabilityTheory.mgf X μ t = 1) :
    ProbabilityTheory.cgf X μ t = 0 := by
  sorry

lemma cgf_neg'
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} :
    ProbabilityTheory.cgf (-X) μ =
      fun t ↦ ProbabilityTheory.cgf X μ (-t) := by
  sorry

lemma cgf_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (c t : ℝ) :
    ProbabilityTheory.cgf (fun _ : Ω ↦ c) μ t = t * c := by
  sorry

lemma cgf_zero_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (t : ℝ) :
    ProbabilityTheory.cgf (fun _ : Ω ↦ 0) μ t = 0 := by
  sorry

lemma cgf_map_identDistrib
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {μ' : Measure Ω'}
    {X : Ω → ℝ} {Y : Ω' → ℝ}
    (h : ProbabilityTheory.IdentDistrib X Y μ μ') :
    ProbabilityTheory.cgf X μ = ProbabilityTheory.cgf Y μ' := by
  sorry

lemma cgf_comp_measurable_equiv
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    (e : MeasurableEquiv Ω Ω') {μ : Measure Ω}
    (X : Ω' → ℝ) :
    ProbabilityTheory.cgf (X ∘ e) μ =
      ProbabilityTheory.cgf X (μ.map e) := by
  sorry

lemma exp_cgf_eq_mgf
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [NeZero μ]
    {X : Ω → ℝ} {t : ℝ}
    (hint : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    Real.exp (ProbabilityTheory.cgf X μ t) =
      ProbabilityTheory.mgf X μ t := by
  sorry

lemma cgf_zero_prob_meas
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} :
    ProbabilityTheory.cgf X μ 0 = 0 := by
  sorry

lemma cgf_add_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} (c t : ℝ)
    (hint : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.cgf (fun ω ↦ X ω + c) μ t =
      ProbabilityTheory.cgf X μ t + t * c := by
  sorry

/-! ### Brainstormed lemmas: independence and sums -/

lemma IndepFun.mgf_mul
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} {t : ℝ}
    (h_indep : ProbabilityTheory.IndepFun X Y μ)
    (hX : AEStronglyMeasurable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hY : AEStronglyMeasurable (fun ω ↦ Real.exp (t * Y ω)) μ) :
    ProbabilityTheory.mgf (fun ω ↦ X ω + Y ω) μ t =
      ProbabilityTheory.mgf X μ t * ProbabilityTheory.mgf Y μ t := by
  sorry

lemma IndepFun.cgf_add'
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} {t : ℝ}
    (h_indep : ProbabilityTheory.IndepFun X Y μ)
    (h_int_X : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (h_int_Y : Integrable (fun ω ↦ Real.exp (t * Y ω)) μ) :
    ProbabilityTheory.cgf (X + Y) μ t =
      ProbabilityTheory.cgf X μ t + ProbabilityTheory.cgf Y μ t := by
  sorry

lemma iIndepFun.mgf_sum'
    {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ι → Ω → ℝ} (h_indep : ProbabilityTheory.iIndepFun X μ)
    (h_meas : ∀ i, Measurable (X i))
    (s : Finset ι) (t : ℝ) :
    ProbabilityTheory.mgf (∑ i ∈ s, X i) μ t =
      ∏ i ∈ s, ProbabilityTheory.mgf (X i) μ t := by
  sorry

lemma iIndepFun.cgf_sum'
    {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ι → Ω → ℝ} (h_indep : ProbabilityTheory.iIndepFun X μ)
    (h_meas : ∀ i, Measurable (X i))
    {s : Finset ι} (t : ℝ)
    (h_int : ∀ i ∈ s, Integrable (fun ω ↦ Real.exp (t * X i ω)) μ) :
    ProbabilityTheory.cgf (∑ i ∈ s, X i) μ t =
      ∑ i ∈ s, ProbabilityTheory.cgf (X i) μ t := by
  sorry

lemma iIndepFun.mgf_sum_identDistrib'
    {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ι → Ω → ℝ} {s : Finset ι} {j : ι} (t : ℝ)
    (h_meas : ∀ i, Measurable (X i))
    (h_indep : ProbabilityTheory.iIndepFun X μ)
    (hident : ∀ i ∈ s, ∀ j ∈ s, ProbabilityTheory.IdentDistrib (X i) (X j) μ μ)
    (hj : j ∈ s) :
    ProbabilityTheory.mgf (∑ i ∈ s, X i) μ t =
      ProbabilityTheory.mgf (X j) μ t ^ s.card := by
  sorry

/-! ### Brainstormed lemmas: Chernoff and tail bounds -/

lemma chernoff_upper_tail_prob
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsFiniteMeasure μ]
    {X : Ω → ℝ} (ε t : ℝ) (ht : 0 ≤ t)
    (h_int : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    μ.real {ω | ε ≤ X ω} ≤
      Real.exp (-t * ε + ProbabilityTheory.cgf X μ t) := by
  sorry

lemma chernoff_lower_tail_prob
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsFiniteMeasure μ]
    {X : Ω → ℝ} (ε t : ℝ) (ht : t ≤ 0)
    (h_int : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    μ.real {ω | X ω ≤ ε} ≤
      Real.exp (-t * ε + ProbabilityTheory.cgf X μ t) := by
  sorry

lemma chernoff_upper_tail_mgf
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsFiniteMeasure μ]
    {X : Ω → ℝ} (ε t : ℝ) (ht : 0 ≤ t)
    (h_int : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    μ.real {ω | ε ≤ X ω} ≤
      Real.exp (-t * ε) * ProbabilityTheory.mgf X μ t := by
  sorry

lemma chernoff_lower_tail_mgf
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsFiniteMeasure μ]
    {X : Ω → ℝ} (ε t : ℝ) (ht : t ≤ 0)
    (h_int : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    μ.real {ω | X ω ≤ ε} ≤
      Real.exp (-t * ε) * ProbabilityTheory.mgf X μ t := by
  sorry

/-! ### Misc technical lemmas (exp and integrability) -/

lemma aemeasurable_exp_mul'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (t : ℝ)
    (hX : AEMeasurable X μ) :
    AEStronglyMeasurable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry

lemma integrable_exp_mul_bounded_above
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsFiniteMeasure μ]
    (X : Ω → ℝ) (t b : ℝ) (ht : 0 ≤ t)
    (hX : AEMeasurable X μ)
    (hb : ∀ᵐ ω ∂μ, X ω ≤ b) :
    Integrable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry

lemma integrable_exp_mul_bounded
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsFiniteMeasure μ]
    (X : Ω → ℝ) {a b t : ℝ}
    (hX : AEMeasurable X μ)
    (hb : ∀ᵐ ω ∂μ, X ω ∈ Set.Icc a b) :
    Integrable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry
