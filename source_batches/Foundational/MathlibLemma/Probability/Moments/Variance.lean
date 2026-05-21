import Mathlib

lemma evariance_nonneg {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    0 ≤ ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_mono_measure {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ ν : Measure Ω} (hμν : μ ≤ ν) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X μ ≤ ProbabilityTheory.evariance X ν := by
  sorry

lemma evariance_restrict_subset {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {s t : Set Ω} (hst : s ⊆ t) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X (μ.restrict s) ≤
      ProbabilityTheory.evariance X (μ.restrict t) := by
  sorry

lemma evariance_restrict_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (s : Set Ω) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X (μ.restrict s) ≤ ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_indicator_le_evariance {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {s : Set Ω} (hs : MeasurableSet s) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (s.indicator X) μ ≤ ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_indicator {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {s : Set Ω} (hs : MeasurableSet s) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (s.indicator X) μ =
      ∫⁻ ω, ‖s.indicator X ω - μ[s.indicator X]‖ₑ ^ 2 ∂μ := by
  sorry

lemma evariance_const (Ω : Type*) {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) (c : ℝ) :
    ProbabilityTheory.evariance (fun _ : Ω => c) μ = 0 := by
  sorry

lemma variance_const (Ω : Type*) {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) (c : ℝ) :
    ProbabilityTheory.variance (fun _ : Ω => c) μ = 0 := by
  sorry

lemma variance_ae_eq_const_iff {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {c : ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ = 0 ∧ μ[X] = c ↔ X =ᵐ[μ] fun _ => c := by
  sorry

lemma variance_ae_eq_const {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {c : ℝ} (h : X =ᵐ[μ] fun _ => c) :
    ProbabilityTheory.variance X μ = 0 := by
  sorry

lemma evariance_eq_zero_iff_expectation_eq {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance X μ = 0 ↔ X =ᵐ[μ] fun _ => μ[X] := by
  sorry

lemma variance_eq_zero_iff_ae_eq_expectation {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ = 0 ↔ X =ᵐ[μ] fun _ => μ[X] := by
  sorry

lemma variance_eq_integral_sq_sub_sq_mean [IsProbabilityMeasure (μ : Measure Ω)]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω) {X : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 2 μ) :
    ProbabilityTheory.variance X μ =
      μ[X ^ 2] - μ[X] ^ 2 := by
  sorry

lemma variance_le_evariance {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    (ProbabilityTheory.variance X μ : ℝ) ≤
      (ProbabilityTheory.evariance X μ).toReal := by
  sorry

lemma variance_eq_toReal_evariance {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance X μ = (ProbabilityTheory.evariance X μ).toReal := by
  sorry

lemma variance_nonneg' {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    0 ≤ ProbabilityTheory.variance X μ := by
  sorry

lemma variance_add_le [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) {X Y : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.variance (X + Y) μ ≤
      2 * (ProbabilityTheory.variance X μ + ProbabilityTheory.variance Y μ) := by
  sorry

lemma variance_sub_le [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) {X Y : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.variance (X - Y) μ ≤
      2 * (ProbabilityTheory.variance X μ + ProbabilityTheory.variance Y μ) := by
  sorry

lemma variance_mono_ae_le [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    {X Y : Ω → ℝ} (hX : AEMeasurable X μ) (hY : AEMeasurable Y μ)
    (hXY : ∀ᵐ ω ∂μ, |X ω| ≤ |Y ω|) :
    ProbabilityTheory.variance X μ ≤ ProbabilityTheory.variance Y μ := by
  sorry

lemma variance_comp_measurePreserving {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {ν : Measure Ω'}
    (f : Ω → Ω') (hf : MeasurePreserving f μ ν)
    (X : Ω' → ℝ) (hX : AEMeasurable X ν) :
    ProbabilityTheory.variance (fun ω => X (f ω)) μ =
      ProbabilityTheory.variance X ν := by
  sorry

lemma evariance_comp_measurePreserving {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {ν : Measure Ω'}
    (f : Ω → Ω') (hf : MeasurePreserving f μ ν)
    (X : Ω' → ℝ) (hX : AEMeasurable X ν) :
    ProbabilityTheory.evariance (fun ω => X (f ω)) μ =
      ProbabilityTheory.evariance X ν := by
  sorry

lemma variance_comp_equiv {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} (e : Ω ≃ᵐ Ω') (X : Ω' → ℝ) :
    ProbabilityTheory.variance (fun ω => X (e ω)) μ =
      ProbabilityTheory.variance X (μ.map e) := by
  sorry

lemma evariance_comp_equiv {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} (e : Ω ≃ᵐ Ω') (X : Ω' → ℝ) :
    ProbabilityTheory.evariance (fun ω => X (e ω)) μ =
      ProbabilityTheory.evariance X (μ.map e) := by
  sorry

lemma variance_ae_eq_of_eq_on {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} (h : X =ᵐ[μ] Y) :
    ProbabilityTheory.variance X μ = ProbabilityTheory.variance Y μ := by
  sorry

lemma evariance_ae_eq_of_eq_on {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} (h : X =ᵐ[μ] Y) :
    ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance Y μ := by
  sorry

lemma evariance_add_const [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    (X : Ω → ℝ) (c : ℝ) (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance (fun ω => X ω + c) μ =
      ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_sub_const [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    (X : Ω → ℝ) (c : ℝ) (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance (fun ω => X ω - c) μ =
      ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_const_add [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    (X : Ω → ℝ) (c : ℝ) (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance (fun ω => c + X ω) μ =
      ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_const_sub [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    (X : Ω → ℝ) (c : ℝ) (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance (fun ω => c - X ω) μ =
      ProbabilityTheory.evariance X μ := by
  sorry

lemma variance_equiv_of_support_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
    (h : μ = ν) (X : Ω → ℝ) :
    ProbabilityTheory.variance X μ = ProbabilityTheory.variance X ν := by
  sorry

lemma evariance_equiv_of_support_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
    (h : μ = ν) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance X ν := by
  sorry

lemma variance_comp_subtype_val {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {s : Set Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun x : s => X x) (μ.restrict s) =
      ProbabilityTheory.variance (fun ω => X ω) (μ.restrict s) := by
  sorry

lemma evariance_comp_subtype_val {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {s : Set Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.evariance (fun x : s => X x) (μ.restrict s) =
      ProbabilityTheory.evariance (fun ω => X ω) (μ.restrict s) := by
  sorry

lemma variance_bounded_of_ae_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : Ω → ℝ} {C : ℝ} (hX : AEMeasurable X μ)
    (hbound : ∀ᵐ ω ∂μ, |X ω| ≤ C) :
    ProbabilityTheory.variance X μ ≤ C ^ 2 := by
  sorry

lemma variance_indicator_le_of_bounded [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {s : Set Ω} {C : ℝ}
    (hX : AEMeasurable X μ) (hs : MeasurableSet s)
    (hbound : ∀ᵐ ω ∂μ, ω ∈ s → |X ω| ≤ C) :
    ProbabilityTheory.variance (s.indicator X) μ ≤ C ^ 2 := by
  sorry

lemma evariance_indicator_le_of_bounded [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {s : Set Ω} {C : ℝ}
    (hX : AEMeasurable X μ) (hs : MeasurableSet s)
    (hbound : ∀ᵐ ω ∂μ, ω ∈ s → |X ω| ≤ C) :
    ProbabilityTheory.evariance (s.indicator X) μ ≤ (ENNReal.ofReal (C ^ 2)) := by
  sorry

lemma variance_le_of_ae_bound_sq [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) {X : Ω → ℝ} {C : ℝ}
    (hX : AEMeasurable X μ)
    (hbound : ∀ᵐ ω ∂μ, (X ω - μ[X]) ^ 2 ≤ C ^ 2) :
    ProbabilityTheory.variance X μ ≤ C ^ 2 := by
  sorry

lemma variance_sum_le [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {ι : Type*} [Fintype ι]
    {X : ι → Ω → ℝ} (hX : ∀ i, ProbabilityTheory.MemLp (X i) 2 μ) :
    ProbabilityTheory.variance (fun ω => ∑ i, X i ω) μ ≤
      (∑ i, Real.sqrt (ProbabilityTheory.variance (X i) μ)) ^ 2 := by
  sorry

lemma variance_sum_le_sum_variance [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {ι : Type*} [Fintype ι] {X : ι → Ω → ℝ}
    (hX : ∀ i, ProbabilityTheory.MemLp (X i) 2 μ) :
    ProbabilityTheory.variance (fun ω => ∑ i, X i ω) μ ≤
      (Finset.univ.sum fun i => ProbabilityTheory.variance (X i) μ) * (Fintype.card ι) := by
  sorry

lemma variance_map_subtype {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {s : Set Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun x : s => X x) (μ.restrict s) =
      ProbabilityTheory.variance X (μ.restrict s) := by
  sorry

lemma variance_map_comap {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {f : Ω' → Ω} (X : Ω → ℝ)
    (hf : Measurable f) :
    ProbabilityTheory.variance (fun x => X (f x)) (Measure.comap f μ) =
      ProbabilityTheory.variance X μ := by
  sorry

lemma evariance_add_le_two_mul [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.evariance (X + Y) μ ≤
      2 * (ProbabilityTheory.evariance X μ + ProbabilityTheory.evariance Y μ) := by
  sorry

lemma variance_smul_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.variance (c • X) μ ≤ c ^ 2 * ProbabilityTheory.variance X μ := by
  sorry

lemma evariance_smul_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (c • X) μ ≤
      ENNReal.ofReal (c ^ 2) * ProbabilityTheory.evariance X μ := by
  sorry

lemma variance_pos_of_not_ae_eq_const {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : Ω → ℝ} (hX : AEMeasurable X μ)
    (hconst : ∀ c : ℝ, X ≠ᵐ[μ] fun _ => c) :
    0 < ProbabilityTheory.variance X μ := by
  sorry

lemma variance_eq_zero_of_ae_eq_const' {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : Ω → ℝ} {c : ℝ} (hX : AEMeasurable X μ)
    (h : X =ᵐ[μ] fun _ => c) :
    ProbabilityTheory.variance X μ = 0 := by
  sorry

lemma variance_bound_of_ae_bound [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {a b : ℝ}
    (h : ∀ᵐ ω ∂μ, X ω ∈ Set.Icc a b) (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ ≤ (b - a) ^ 2 := by
  sorry

lemma variance_nonneg_real {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    0 ≤ ProbabilityTheory.variance X μ := by
  sorry

lemma variance_comp_mul {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun ω => c * X ω) μ =
      c ^ 2 * ProbabilityTheory.variance X μ := by
  sorry

lemma evariance_comp_mul {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (fun ω => c * X ω) μ =
      ENNReal.ofReal (c ^ 2) * ProbabilityTheory.evariance X μ := by
  sorry

lemma variance_pow_two_le_expectation_fourth [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 4 μ) :
    ProbabilityTheory.variance (fun ω => X ω ^ 2) μ ≤ μ[X ^ 4] := by
  sorry

lemma variance_comp_neg {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun ω => -X ω) μ =
      ProbabilityTheory.variance X μ := by
  sorry

lemma evariance_comp_neg {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.evariance (fun ω => -X ω) μ =
      ProbabilityTheory.evariance X μ := by
  sorry

lemma evariance_map {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {f : Ω' → Ω}
    (X : Ω → ℝ) (hf : Measurable f) :
    ProbabilityTheory.evariance (fun x => X (f x)) (Measure.comap f μ) =
      ProbabilityTheory.evariance X μ := by
  sorry

lemma variance_map_comp {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω'} {f : Ω' → Ω}
    (X : Ω → ℝ) (hf : Measurable f) :
    ProbabilityTheory.variance (fun x => X (f x)) μ =
      ProbabilityTheory.variance X (μ.map f) := by
  sorry

lemma variance_sum_indep [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {ι : Type*} [Fintype ι]
    {X : ι → Ω → ℝ} (hX : ∀ i, ProbabilityTheory.MemLp (X i) 2 μ)
    (hind : Set.Pairwise (Set.univ : Set ι) fun i j => X i ⟂ᵢ[μ] X j) :
    ProbabilityTheory.variance (fun ω => ∑ i, X i ω) μ =
      ∑ i, ProbabilityTheory.variance (X i) μ := by
  sorry

lemma variance_sum_indep' [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {ι : Type*} {s : Finset ι}
    {X : ι → Ω → ℝ} (hX : ∀ i ∈ s, ProbabilityTheory.MemLp (X i) 2 μ)
    (hind : Set.Pairwise ↑s fun i j => X i ⟂ᵢ[μ] X j) :
    ProbabilityTheory.variance (fun ω => ∑ i ∈ s, X i ω) μ =
      ∑ i ∈ s, ProbabilityTheory.variance (X i) μ := by
  sorry

lemma variance_ae_eq_of_sub_ae_zero {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ}
    (h : X - Y =ᵐ[μ] fun _ => 0) :
    ProbabilityTheory.variance X μ = ProbabilityTheory.variance Y μ := by
  sorry

lemma evariance_ae_eq_of_sub_ae_zero {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ}
    (h : X - Y =ᵐ[μ] fun _ => 0) :
    ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance Y μ := by
  sorry

lemma variance_bind {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {f : Ω → Measure Ω'}
    (X : Ω' → ℝ) :
    ProbabilityTheory.variance X (Measure.bind f μ) =
      ProbabilityTheory.variance (fun ω => X) (Measure.bind f μ) := by
  sorry

lemma variance_condexp_le [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {m' : MeasurableSpace Ω} [hm' : m' ≤ mΩ]
    {X : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) :
    ProbabilityTheory.variance (MeasureTheory.condexp m' μ X) μ ≤
      ProbabilityTheory.variance X μ := by
  sorry

lemma variance_condexp_eq_zero_of_measurable
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {m' : MeasurableSpace Ω} (hm' : m' ≤ mΩ)
    {X : Ω → ℝ} (hX : AEMeasurable X μ) (hXm : Measurable[m'] X) :
    ProbabilityTheory.variance (MeasureTheory.condexp m' μ X) μ =
      ProbabilityTheory.variance X μ := by
  sorry

lemma variance_add_covariance [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.variance (X + Y) μ =
      ProbabilityTheory.variance X μ + ProbabilityTheory.variance Y μ +
        2 * ProbabilityTheory.cov X Y μ := by
  sorry

lemma evariance_add_covariance [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.evariance (X + Y) μ =
      ProbabilityTheory.evariance X μ +
        ProbabilityTheory.evariance Y μ +
        2 • ENNReal.ofReal (ProbabilityTheory.cov X Y μ) := by
  sorry

lemma variance_real_add_real [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.variance (X + Y) μ =
      ProbabilityTheory.variance X μ + 2 * ProbabilityTheory.cov X Y μ +
        ProbabilityTheory.variance Y μ := by
  sorry

lemma variance_indicator_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {s : Set Ω} (hs : MeasurableSet s) :
    ProbabilityTheory.variance (s.indicator (fun _ : Ω => 1 : Ω → ℝ)) μ =
      μ s * (1 - μ s) := by
  sorry

lemma variance_comp_ae_measurable
    {Ω Ω' : Type*} {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} {ν : Measure Ω'}
    (f : Ω → Ω') (hf : AEMeasurable f μ)
    (X : Ω' → ℝ) (hX : AEMeasurable X ν) :
    ProbabilityTheory.variance (fun ω => X (f ω)) μ =
      ProbabilityTheory.variance (fun ω => X (f ω)) μ := by
  sorry

lemma variance_nonneg_var {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    0 ≤ ProbabilityTheory.variance X μ := by
  sorry

lemma variance_le_expectation_sq' [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ ≤ μ[X ^ 2] := by
  sorry

lemma evariance_le_expectation_sq [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance X μ ≤ ENNReal.ofReal (μ[X ^ 2]) := by
  sorry
