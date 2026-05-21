import Mathlib

theorem Martingale.eq_of_eq_condExp {Ω E ι} [Preorder ι] [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0}
    {f g : ι → Ω → E} (hf : Martingale f ℱ μ)
    (hfg : ∀ i, μ[g i|ℱ i] =ᵐ[μ] f i) : ∀ i, g i =ᵐ[μ] f i := by
  sorry

theorem Martingale.eq_of_submartingale_supermartingale {Ω E ι} [Preorder ι] [PartialOrder E]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hsub : Submartingale f ℱ μ) (hsup : Supermartingale f ℱ μ) :
    Martingale f ℱ μ := by
  sorry

theorem Martingale.comp_tendsto {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) {φ : E → F} (hlin : ContinuousLinearMap ℝ E F)
    (hφ : φ = hlin) :
    Martingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry

theorem Martingale.comp_continuousLinearMap {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (T : E →L[ℝ] F) :
    Martingale (fun i ω => T (f i ω)) ℱ μ := by
  sorry

theorem Martingale.comp_isometry {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [CompleteSpace E] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (T : E →L[ℝ] F) (hiso : Isometry T) :
    Martingale (fun i ω => T (f i ω)) ℱ μ := by
  sorry

theorem Martingale.comp_affine {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [CompleteSpace E] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (T : E →L[ℝ] F) (b : F) :
    Martingale (fun i ω => T (f i ω) + b) ℱ μ := by
  sorry

theorem Martingale.comp_convexFunction {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) {φ : ℝ → ℝ} (hφ : ConvexOn ℝ (Set.univ) φ)
    (hφ_mono : MonotoneOn φ Set.univ)
    (hφ0 : φ 0 = 0) :
    Submartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry

theorem Martingale.ae_eq_of_setIntegral_eq {Ω E ι} [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] [SigmaFinite μ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0}
    {f g : ι → Ω → E} (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ)
    (h0 : f = g 0)
    (hset : ∀ i j, i ≤ j →
      ∀ s, MeasurableSet[ℱ i] s →
        ∫ ω in s, f j ω ∂μ = ∫ ω in s, g j ω ∂μ) :
    f = g := by
  sorry

theorem Martingale.integrable_sup_norm (Ω E ι) [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {m0 : MeasurableSpace Ω} (μ : Measure Ω)
    {ℱ : Filtration ι m0} {f : ι → Ω → E} (hf : Martingale f ℱ μ)
    [IsFiniteMeasure μ] (hfin : ∀ i, Integrable (fun ω => ‖f i ω‖) μ) :
    ∀ i, Integrable (fun ω => ‖f i ω‖) μ := by
  sorry

theorem Martingale.integrable_max_two {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ)
    (h01 : Integrable (f 0) μ) (h02 : Integrable (f 1) μ) :
    Integrable (fun ω => max (f 0 ω) (f 1 ω)) μ := by
  sorry

theorem Martingale.condExp_eq_self {Ω E ι} [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFinite μ] {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (i : ι) :
    μ[f i|ℱ i] =ᵐ[μ] f i := by
  sorry

theorem Martingale.condExp_le_of_supermartingale {Ω ι} [Preorder ι] [LE ℝ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) {i j} (hij : i ≤ j) :
    μ[f j|ℱ i] ≤ᵐ[μ] μ[f i|ℱ i] := by
  sorry

theorem Martingale.ae_eq_const_of_tail_trivial {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ)
    (htail : ∀ i, ℱ i = ⊥) :
    ∀ i, ∃ c : E, f i =ᵐ[μ] fun _ => c := by
  sorry

theorem Martingale.sub_martingale_add_predictable {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hg : PredictableProcess ℱ g)
    (hg0 : g 0 = 0) :
    Martingale (fun i ω => f i ω + g i ω) ℱ μ := by
  sorry

theorem Martingale.independentIncrements_zero_mean {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hadp : Adapted ℱ f)
    (hind : ∀ i j, i < j → IndepFun (f j - f i) (ℱ i).measurableSpace μ)
    (hmeanzero : ∀ i j, i < j → ∫ ω, (f j ω - f i ω) ∂μ = 0) :
    Martingale f ℱ μ := by
  sorry

theorem Martingale.comp_indicator {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E} {s : Set Ω}
    (hf : Martingale f ℱ μ) (hs : ∀ i, MeasurableSet[ℱ i] s) :
    Martingale (fun i ω => s.indicator (f i) ω) ℱ μ := by
  sorry

theorem Martingale.comp_restrict {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {μ' : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (hμ' : μ' ≪ μ) :
    Martingale f ℱ μ' := by
  sorry

theorem Martingale.comp_equiv {Ω Ω' E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {m0' : MeasurableSpace Ω'} {μ : Measure Ω} {μ' : Measure Ω'}
    {ℱ : Filtration ι m0} {ℱ' : Filtration ι m0'}
    (e : Ω ≃ᵐ Ω') (hfil : ∀ i, ℱ' i = (ℱ i).comap e.symm) {f' : ι → Ω' → E}
    (h : ∀ i ω', f' i ω' = (fun ω => f' i (e ω)) (e.symm ω')) :
    Martingale f' ℱ' μ' ↔
      Martingale (fun i ω => f' i (e ω)) ℱ (Measure.map e μ') := by
  sorry

theorem Martingale.stoppedValue_martingale {Ω E ι} [Preorder ι] [OrderBot ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E} (hf : Martingale f ℱ μ)
    {τ : Ω → ι} (hτ : IsStoppingTime ℱ τ)
    (hbounded : ∀ ω, τ ω ≤ ⊥) :
    Martingale (fun i => stoppedValue f τ) ℱ μ := by
  sorry

theorem Martingale.stoppedValue_supermartingale {Ω ι} [Preorder ι] [OrderBot ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [NormedAddCommGroup ℝ] [NormedSpace ℝ ℝ] [CompleteSpace ℝ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ)
    {τ : Ω → ι} (hτ : IsStoppingTime ℱ τ) (hbounded : ∀ ω, τ ω ≤ ⊥) :
    Supermartingale (fun i => stoppedValue f τ) ℱ μ := by
  sorry

theorem Supermartingale.integrable_min {Ω ι} [Preorder ι] [LE ℝ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) (hg : Supermartingale g ℱ μ) :
    ∀ i, Integrable (fun ω => min (f i ω) (g i ω)) μ := by
  sorry

theorem Submartingale.integrable_max {Ω ι} [Preorder ι] [LE ℝ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hg : Submartingale g ℱ μ) :
    ∀ i, Integrable (fun ω => max (f i ω) (g i ω)) μ := by
  sorry

theorem Martingale.bddInL2_meanSquare {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hL2 : ∀ i, Integrable (fun ω => (f i ω)^2) μ) :
    True := by
  sorry

theorem Martingale.comp_measurable {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [CompleteSpace E] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) {φ : E → F} (hφ : Continuous φ) (hφ0 : φ 0 = 0) :
    Submartingale (fun i ω => ‖φ (f i ω)‖) ℱ μ := by
  sorry

theorem Martingale.comp_bounded {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) {φ : E → ℝ} (hφ : LipschitzWith 1 φ) (hφ0 : φ 0 = 0) :
    Submartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry

theorem Submartingale.smul_const_le {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) {c : ℝ} (hc : 0 ≤ c) :
    Submartingale (fun i ω => c * f i ω) ℱ μ := by
  sorry

theorem Supermartingale.smul_const_ge {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) {c : ℝ} (hc : 0 ≤ c) :
    Supermartingale (fun i ω => c * f i ω) ℱ μ := by
  sorry

theorem Martingale.sub_supermartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Supermartingale g ℱ μ) :
    Submartingale (fun i ω => f i ω - g i ω) ℱ μ := by
  sorry

theorem Martingale.sub_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Submartingale g ℱ μ) :
    Supermartingale (fun i ω => f i ω - g i ω) ℱ μ := by
  sorry

theorem Supermartingale.add_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ) (c : ℝ) :
    Supermartingale (fun i ω => f i ω + c) ℱ μ := by
  sorry

theorem Submartingale.add_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Submartingale f ℱ μ) (c : ℝ) :
    Submartingale (fun i ω => f i ω + c) ℱ μ := by
  sorry

theorem Martingale.add_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) (c : ℝ) :
    Martingale (fun i ω => f i ω + c) ℱ μ := by
  sorry

theorem Martingale.sub_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) (c : ℝ) :
    Martingale (fun i ω => f i ω - c) ℱ μ := by
  sorry

theorem Supermartingale.sub_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ) (c : ℝ) :
    Supermartingale (fun i ω => f i ω - c) ℱ μ := by
  sorry

theorem Submartingale.sub_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Submartingale f ℱ μ) (c : ℝ) :
    Submartingale (fun i ω => f i ω - c) ℱ μ := by
  sorry

theorem Martingale.sub_martingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ) :
    Martingale (fun i ω => f i ω - g i ω) ℱ μ := by
  sorry

theorem Martingale.sq_integrable {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hL2 : ∀ i, Integrable (fun ω => (f i ω)^2) μ) :
    True := by
  sorry

theorem Martingale.comp_abs_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => |f i ω|) ℱ μ := by
  sorry

theorem Martingale.comp_posPart_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => Real.posPart (f i ω)) ℱ μ := by
  sorry

theorem Martingale.comp_negPart_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => Real.negPart (f i ω)) ℱ μ := by
  sorry

theorem Supermartingale.comp_abs_supermartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ) :
    Supermartingale (fun i ω => -|f i ω|) ℱ μ := by
  sorry

theorem Submartingale.comp_abs_submartingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Submartingale f ℱ μ) :
    Submartingale (fun i ω => |f i ω|) ℱ μ := by
  sorry

theorem Martingale.integrable_min_max {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ) :
    ∀ i, Integrable (fun ω => max (min (f i ω) (g i ω)) 0) μ := by
  sorry

theorem Submartingale.add_supermartingale {Ω ι} [Preorder ι]
    [AddLeftMono ℝ] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hg : Supermartingale g ℱ μ)
    (hmono : ∀ i, Integrable (f i + g i) μ) :
    Martingale (fun i ω => f i ω + g i ω) ℱ μ := by
  sorry

theorem Martingale.sup_martingale_real {Ω ι} [Preorder ι]
    [SigmaFinite μ] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ) :
    Submartingale (fun i ω => max (f i ω) (g i ω)) ℱ μ := by
  sorry

theorem Martingale.inf_martingale_real {Ω ι} [Preorder ι]
    [SigmaFinite μ] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (hg : Martingale g ℱ μ) :
    Supermartingale (fun i ω => min (f i ω) (g i ω)) ℱ μ := by
  sorry

theorem Martingale.bound_of_supermartingale_abs {Ω ι} [Preorder ι]
    [IsFiniteMeasure μ] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hbound : ∀ i, Supermartingale (fun j ω => |f j ω|) ℱ μ) :
    True := by
  sorry

theorem Martingale.integrable_max_over_range_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ) (N : ℕ)
    (hint : ∀ n ≤ N, Integrable (f n) μ) :
    Integrable (fun ω => Finset.sup (Finset.range (N+1)) (fun n => f n ω)) μ := by
  sorry

theorem Submartingale.integrable_max_over_range_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) (N : ℕ)
    (hint : ∀ n ≤ N, Integrable (f n) μ) :
    Integrable (fun ω => Finset.sup (Finset.range (N+1)) (fun n => f n ω)) μ := by
  sorry

theorem Supermartingale.integrable_inf_over_range_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) (N : ℕ)
    (hint : ∀ n ≤ N, Integrable (f n) μ) :
    Integrable (fun ω => Finset.inf (Finset.range (N+1)) (fun n => f n ω)) μ := by
  sorry

theorem Submartingale.mono_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f g : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) (hg : Submartingale g 𝒢 μ)
    (hmono : ∀ n, f n ≤ᵐ[μ] g n) :
    Submartingale (fun n ω => max (f n ω) (g n ω)) 𝒢 μ := by
  sorry

theorem Supermartingale.anti_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f g : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) (hg : Supermartingale g 𝒢 μ)
    (hanti : ∀ n, g n ≤ᵐ[μ] f n) :
    Supermartingale (fun n ω => min (f n ω) (g n ω)) 𝒢 μ := by
  sorry

theorem Martingale.mul_predictable_nat [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f ξ : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hbdd : ∀ n ω, |ξ n ω| ≤ 1)
    (hnonneg : ∀ n ω, 0 ≤ ξ n ω) :
    Martingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry

theorem Submartingale.mul_nonneg_nat [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f ξ : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hnonneg : ∀ n ω, 0 ≤ ξ n ω) :
    Submartingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry

theorem Supermartingale.mul_nonpos_nat [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f ξ : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hnonpos : ∀ n ω, ξ n ω ≤ 0) :
    Supermartingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry

theorem Martingale.comp_bounded_predictable_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} {ξ : ℕ → Ω → ℝ}
    (hf : Martingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hbdd : ∀ n ω, |ξ n ω| ≤ 1) :
    Martingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry

theorem Submartingale.zero_le_of_predictable_range [Preorder ℝ]
    [SigmaFiniteFiltration μ 𝒢]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    (hpred : Adapted 𝒢 fun n => f (n+1)) :
    ∀ n, f 0 ≤ᵐ[μ] f n := by
  sorry

theorem Supermartingale.le_zero_of_predictable_range [Preorder ℝ]
    [SigmaFiniteFiltration μ 𝒢]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ)
    (hpred : Adapted 𝒢 fun n => f (n+1)) :
    ∀ n, f n ≤ᵐ[μ] f 0 := by
  sorry

theorem Martingale.eq_const_of_predictable_range [SigmaFiniteFiltration μ 𝒢]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f : ℕ → Ω → E} (hf : Martingale f 𝒢 μ)
    (hpred : Adapted 𝒢 fun n => f (n+1)) :
    ∃ c : Ω → E, ∀ n, f n =ᵐ[μ] c := by
  sorry

theorem Submartingale.integrable_stoppedValue_bdd_nat
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    [NormedAddCommGroup ℝ] [NormedSpace ℝ ℝ] [CompleteSpace ℝ]
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) {τ : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) (N : ℕ)
    (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry

theorem Supermartingale.integrable_stoppedValue_bdd_nat
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    [NormedAddCommGroup ℝ] [NormedSpace ℝ ℝ] [CompleteSpace ℝ]
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) {τ : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) (N : ℕ)
    (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry

theorem Martingale.integrable_stoppedValue_bdd_nat
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    [NormedAddCommGroup ℝ] [NormedSpace ℝ ℝ] [CompleteSpace ℝ]
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ) {τ : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ) (N : ℕ)
    (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry

theorem Martingale.integral_eq_const_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ) (n : ℕ) :
    ∫ ω, f n ω ∂μ = ∫ ω, f 0 ω ∂μ := by
  sorry

theorem Submartingale.integral_monotone_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) :
    Monotone fun n => ∫ ω, f n ω ∂μ := by
  sorry

theorem Supermartingale.integral_antitone_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) :
    Antitone fun n => ∫ ω, f n ω ∂μ := by
  sorry

theorem Martingale.integral_const_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ) :
    ∀ n, ∫ ω, f n ω ∂μ = ∫ ω, f 0 ω ∂μ := by
  sorry

theorem Submartingale.condExp_sub_nonneg_nat'
    [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) (n : ℕ) :
    0 ≤ᵐ[μ] μ[f (n+1) - f n|𝒢 n] := by
  sorry

theorem Supermartingale.condExp_sub_nonneg_nat'
    [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) (n : ℕ) :
    0 ≤ᵐ[μ] μ[f n - f (n+1)|𝒢 n] := by
  sorry

theorem Martingale.condExp_sub_eq_zero_nat'
    [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ) (n : ℕ) :
    μ[f (n+1) - f n|𝒢 n] =ᵐ[μ] 0 := by
  sorry

theorem Submartingale.comp_monotone_convex {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) {φ : ℝ → ℝ}
    (hφ : ConvexOn ℝ Set.univ φ) (hmono : Monotone φ) :
    Submartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry

theorem Supermartingale.comp_antitone_concave {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) {φ : ℝ → ℝ}
    (hφ : ConcaveOn ℝ Set.univ φ) (hmono : Antitone φ) :
    Supermartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry

theorem Submartingale.sq_submartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => (f i ω)^2) ℱ μ := by
  sorry

theorem Martingale.ae_tendsto_L2 {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hCauchy : Cauchy (Filter.map (fun i => fun ω => f i ω) atTop)) :
    True := by
  sorry

theorem Submartingale.ae_tendsto_L1 {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ)
    (hbound : ∀ i, Integrable (fun ω => |f i ω|) μ) :
    True := by
  sorry

theorem Supermartingale.ae_tendsto_L1 {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ)
    (hbound : ∀ i, Integrable (fun ω => |f i ω|) μ) :
    True := by
  sorry

theorem Martingale.comp_log_submartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hpos : ∀ i, f i >ᵐ[μ] 0) :
    Submartingale (fun i ω => Real.log (f i ω)) ℱ μ := by
  sorry

theorem Martingale.comp_exp_supermartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) :
    Supermartingale (fun i ω => Real.exp (f i ω)) ℱ μ := by
  sorry

theorem Martingale.comp_power_submartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (p : ℝ)
    (hp : 1 ≤ p)
    (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => (f i ω)^p) ℱ μ := by
  sorry

theorem Martingale.comp_power_supermartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (p : ℝ)
    (hp : 0 < p ∧ p ≤ 1)
    (hf : Martingale f ℱ μ) :
    Supermartingale (fun i ω => (f i ω)^p) ℱ μ := by
  sorry

theorem Submartingale.max_martingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => Finset.sup (Finset.range (Nat.succ (Classical.choice (Classical.decEq ℕ)))) (fun n => f n ω)) ℱ μ := by
  sorry

theorem Supermartingale.min_martingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Supermartingale (fun i ω => Finset.inf (Finset.range (Nat.succ (Classical.choice (Classical.decEq ℕ)))) (fun n => f n ω)) ℱ μ := by
  sorry

theorem Martingale.comp_indicator_predictable {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (s : ι → Set Ω)
    (hs : ∀ i, MeasurableSet[ℱ i] (s i)) :
    Martingale (fun i ω => (s i).indicator (f i) ω) ℱ μ := by
  sorry

theorem Submartingale.comp_indicator_predictable {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (s : ι → Set Ω)
    (hs : ∀ i, MeasurableSet[ℱ i] (s i)) :
    Submartingale (fun i ω => (s i).indicator (f i) ω) ℱ μ := by
  sorry

theorem Supermartingale.comp_indicator_predictable {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) (s : ι → Set Ω)
    (hs : ∀ i, MeasurableSet[ℱ i] (s i)) :
    Supermartingale (fun i ω => (s i).indicator (f i) ω) ℱ μ := by
  sorry
