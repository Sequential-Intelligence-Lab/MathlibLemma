import Mathlib

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/

/-- If `t` is in the interior of the integrable exponential set of `X`, then `X` is integrable
    against the tilted measure `μ.tilted (t * X ·)`. -/
lemma integrable_tilted_mul_of_mem_interior_integrableExpSet
    (ht : t ∈ interior (integrableExpSet X μ)) :
    Integrable X (μ.tilted (t * X ·)) := by
  sorry

/-- If `t` is in `integrableExpSet X μ` and `s ≤ t`, then `s` is in `integrableExpSet X μ`. -/
lemma integrableExpSet_downward_closed
    (ht : t ∈ integrableExpSet X μ) (hst : s ≤ t) :
    s ∈ integrableExpSet X μ := by
  sorry

/-- If `X` and `Y` are equal almost everywhere, then `integrableExpSet X μ = integrableExpSet Y μ`. -/
lemma integrableExpSet_congr_ae (hXY : X =ᵐ[μ] Y) :
    integrableExpSet X μ = integrableExpSet Y μ := by
  sorry

/-- If `X` is essentially bounded, then `integrableExpSet X μ` is all of `ℝ`. -/
lemma integrableExpSet_univ_of_essBounded
    (hX : EssentiallyBounded X μ) :
    integrableExpSet X μ = (⊤ : Set ℝ) := by
  sorry

/-- If `X` is integrable against `μ`, then `0 ∈ integrableExpSet X μ`. -/
lemma zero_mem_integrableExpSet_of_integrable (hX : Integrable X μ) :
    (0 : ℝ) ∈ integrableExpSet X μ := by
  sorry

/-- If `X` is square-integrable, then there exists `ε > 0` such that `[-ε, ε] ⊆ integrableExpSet X μ`. -/
lemma subset_integrableExpSet_of_memLp_two
    (hX : MemLp X (2 : ℝ≥0∞) μ) :
    ∃ ε > (0 : ℝ), Icc (-ε) ε ⊆ integrableExpSet X μ := by
  sorry

/-- If `t` and `s` are in the interior of the integrable exponential set, then also the segment
    between them is in the interior. -/
lemma segment_subset_interior_integrableExpSet
    (ht : t ∈ interior (integrableExpSet X μ))
    (hs : s ∈ interior (integrableExpSet X μ)) :
    segment ℝ t s ⊆ interior (integrableExpSet X μ) := by
  sorry

/-- If the moment generating function exists in a neighborhood of `t`, then it is differentiable
    there as a function `ℝ → ℝ`. -/
lemma differentiableOn_mgf_of_mem_interior_integrableExpSet
    (ht : t ∈ interior (integrableExpSet X μ)) :
    DifferentiableOn ℝ (fun r ↦ mgf X μ r) (interior (integrableExpSet X μ)) := by
  sorry

/-- If the mgf is finite in a neighborhood of `t`, then it is strict positive in that neighborhood. -/
lemma mgf_pos_of_mem_interior_integrableExpSet
    (ht : t ∈ interior (integrableExpSet X μ)) :
    ∀ᶠ r in 𝓝 t, 0 < mgf X μ r := by
  sorry

/-- The cumulant generating function `cgf X μ` is real-valued (no `±∞`) on the interior
    of `integrableExpSet X μ`. -/
lemma cgf_isReal_of_mem_interior_integrableExpSet
    (ht : t ∈ interior (integrableExpSet X μ)) :
    IsReal (cgf X μ t) := by
  sorry

/-- If `X` is centered under `μ`, then `deriv (cgf X μ) 0 = 0`. -/
lemma deriv_cgf_zero_of_integral_zero
    (hX : Integrable X μ)
    (hmean : ∫ ω, X ω ∂μ = 0) :
    deriv (cgf X μ) 0 = 0 := by
  sorry

/-- If `X` has finite variance under `μ`, then the second derivative of `cgf` at `0` equals
    the variance of `X`. -/
lemma iteratedDeriv_two_cgf_at_zero_eq_variance
    (hX : MemLp X (2 : ℝ≥0∞) μ)
    (h0 : 0 ∈ interior (integrableExpSet X μ)) :
    iteratedDeriv 2 (cgf X μ) 0 = Var[X; μ] := by
  sorry

/-- If `X` and `Y` are independent and integrable exponentials, then the cgf of `X + Y` is the sum
    of their cgfs. -/
lemma cgf_add_of_indep
    (hXY : IndepFun X Y μ)
    (hX : t ∈ interior (integrableExpSet X μ))
    (hY : t ∈ interior (integrableExpSet Y μ)) :
    cgf (fun ω ↦ X ω + Y ω) μ t = cgf X μ t + cgf Y μ t := by
  sorry

/-- The mgf of `-X` under `μ` is related to the mgf of `X` by `mgf (-X) μ t = mgf X μ (-t)`. -/
lemma mgf_neg (t : ℝ) :
    mgf (fun ω ↦ -X ω) μ t = mgf X μ (-t) := by
  sorry

/-- The cgf of `-X` under `μ` is related to the cgf of `X` by `cgf (-X) μ t = cgf X μ (-t)`. -/
lemma cgf_neg (t : ℝ) :
    cgf (fun ω ↦ -X ω) μ t = cgf X μ (-t) := by
  sorry

/-- Scaling the random variable scales the argument of the mgf. -/
lemma mgf_smul (a : ℝ) :
    mgf (fun ω ↦ a * X ω) μ t = mgf X μ (a * t) := by
  sorry

/-- Scaling the random variable scales the argument of the cgf. -/
lemma cgf_smul (a : ℝ) :
    cgf (fun ω ↦ a * X ω) μ t = cgf X μ (a * t) := by
  sorry

/-- For independent `X` and `Y`, the mgf of `X + Y` is the product of the mgfs. -/
lemma mgf_add_of_indep
    (hXY : IndepFun X Y μ)
    (hX : t ∈ integrableExpSet X μ)
    (hY : t ∈ integrableExpSet Y μ) :
    mgf (fun ω ↦ X ω + Y ω) μ t = mgf X μ t * mgf Y μ t := by
  sorry

/-- The mgf of a constant random variable equals `exp (t * c)`. -/
lemma mgf_const (c : ℝ) :
    mgf (fun _ : Ω ↦ c) μ t = exp (t * c) := by
  sorry

/-- The cgf of a constant random variable equals `t * c`. -/
lemma cgf_const (c : ℝ) :
    cgf (fun _ : Ω ↦ c) μ t = t * c := by
  sorry

/-- A bound on the mgf near `0` in terms of a moment bound. -/
lemma mgf_le_of_moment_bound
    (hX : MemLp X (2 : ℝ≥0∞) μ)
    (hc : ∀ᵐ ω ∂μ, |X ω| ≤ c)
    (hsmall : |t| ≤ (1 : ℝ)) :
    mgf X μ t ≤ exp (t^2 * c^2) := by
  sorry

/-- The cgf at `0` is zero. -/
lemma cgf_zero (hX : Integrable (fun ω ↦ exp (0 * X ω)) μ := by simp) :
    cgf X μ 0 = 0 := by
  sorry

/-- The mgf at `0` is `1`. -/
lemma mgf_zero : mgf X μ 0 = 1 := by
  sorry

/-- If `X` is a.s. zero, then `cgf X μ t = 0` for all `t`. -/
lemma cgf_ae_zero (hX0 : X =ᵐ[μ] 0) :
    cgf X μ t = 0 := by
  sorry

/-- If `X` is a.s. constant `c`, then `cgf X μ t = t * c`. -/
lemma cgf_ae_const (c : ℝ) (hXc : X =ᵐ[μ] fun _ ↦ c) :
    cgf X μ t = t * c := by
  sorry

/-- If `X` is a.s. zero, then `mgf X μ t = 1` for all `t`. -/
lemma mgf_ae_zero (hX0 : X =ᵐ[μ] 0) :
    mgf X μ t = 1 := by
  sorry

/-- If `X` is a.s. constant `c`, then `mgf X μ t = exp (t * c)`. -/
lemma mgf_ae_const (c : ℝ) (hXc : X =ᵐ[μ] fun _ ↦ c) :
    mgf X μ t = exp (t * c) := by
  sorry

/-- Bound `cgf` by `log (mgf)` when the mgf is finite and positive. -/
lemma cgf_eq_log_mgf
    (ht : Integrable (fun ω ↦ exp (t * X ω)) μ)
    (hpos : 0 < mgf X μ t) :
    cgf X μ t = Real.log (mgf X μ t) := by
  sorry

/-- The derivative of `log (mgf X μ)` equals the derivative of `cgf X μ` at points where both exist. -/
lemma deriv_log_mgf_eq_deriv_cgf
    (ht : t ∈ interior (integrableExpSet X μ)) :
    deriv (fun r ↦ Real.log (mgf X μ r)) t = deriv (cgf X μ) t := by
  sorry

/-- The second derivative of `log (mgf X μ)` at `t` equals the variance under the tilted measure. -/
lemma secondDeriv_log_mgf_eq_variance_tilted
    (ht : t ∈ interior (integrableExpSet X μ)) :
    iteratedDeriv 2 (fun r ↦ Real.log (mgf X μ r)) t
      = Var[X; μ.tilted (t * X ·)] := by
  sorry

/-- Monotonicity of `cgf` in `t` when `X` is non-negative a.e. -/
lemma cgf_mono_of_nonneg_ae
    (hX : 0 ≤ᵐ[μ] X) :
    Monotone (fun t ↦ cgf X μ t) := by
  sorry

/-- Convexity of `cgf X μ`. -/
lemma convexOn_cgf :
    ConvexOn ℝ (univ : Set ℝ) (fun t ↦ cgf X μ t) := by
  sorry

/-- Strict convexity of `cgf X μ` if `X` is non-constant under `μ`. -/
lemma strictConvexOn_cgf
    (hnonconst : ¬ ∀ᵐ ω ∂μ, X ω = X (Classical.choice inferInstance)) :
    StrictConvexOn ℝ (univ : Set ℝ) (fun t ↦ cgf X μ t) := by
  sorry

/-- If the cgf of `X` is defined on all reals and finite, then `X` has finite moments of all orders. -/
lemma memLp_of_cgf_finite_all (h : ∀ t : ℝ, Integrable (fun ω ↦ exp (t * X ω)) μ) :
    ∀ p : ℝ≥0∞, MemLp X p μ := by
  sorry

/-- The cgf uniquely determines the law of `X` if the mgf is finite on a neighborhood of `0`. -/
lemma law_eq_of_cgf_eq
    (μX μY : Measure ℝ)
    (hX : ∀ t ∈ Ioo (-1 : ℝ) 1, ∫ x, Real.exp (t * x) ∂μX < ⊤)
    (hY : ∀ t ∈ Ioo (-1 : ℝ) 1, ∫ x, Real.exp (t * x) ∂μY < ⊤)
    (heq : ∀ t ∈ Ioo (-1 : ℝ) 1,
      cgf (fun x ↦ x) μX t = cgf (fun x ↦ x) μY t) :
    μX = μY := by
  sorry

/-- If two real-valued random variables have the same cgf near `0`, then they have the same law. -/
lemma law_eq_of_cgf_eq_near_zero
    (hX : ∀ᵐ ω ∂μ, True)
    (hY : ∀ᵐ ω ∂μ, True)
    (hcgf : ∀ᶠ t in 𝓝 (0 : ℝ),
      cgf X μ t = cgf Y μ t) :
    (Measure.map X μ) = (Measure.map Y μ) := by
  sorry

/-
  Lemmas involving the tilted measure more systematically.
-/

/-- The Radon–Nikodym derivative of the tilted measure `μ.tilted f` with respect to `μ`. -/
lemma rnDeriv_tilted (f : Ω → ℝ) :
    (μ.tilted f).rnDeriv μ =ᵐ[μ] fun ω ↦ ENNReal.ofReal (exp (f ω) / ∫ x, exp (f x) ∂μ) := by
  sorry

/-- Characterization of expectations under the tilted measure in terms of covariance. -/
lemma integral_tilted_eq_integral_add_cov
    (ht : t ∈ interior (integrableExpSet X μ))
    (g : Ω → ℝ)
    (hg : Integrable g μ) :
    ∫ ω, g ω ∂(μ.tilted (t * X ·))
      = ∫ ω, g ω ∂μ
        + t * Covar X g μ / (mgf X μ t) := by
  sorry

/-- The tilted measures at different tilt parameters `t` and `s` are mutually absolutely continuous. -/
lemma tilted_mutualAbsolutelyContinuous (f : Ω → ℝ) :
    (μ.tilted (t * f ·)) ≪≫ (μ.tilted (s * f ·)) := by
  sorry

/-- A formula for the Radon–Nikodym derivative between two tilted measures of the same base
    measure but different parameters. -/
lemma rnDeriv_tilted_tilted (f : Ω → ℝ) :
    ((μ.tilted (t * f ·)).rnDeriv (μ.tilted (s * f ·)))
      =ᵐ[μ.tilted (s * f ·)]
        fun ω ↦ ENNReal.ofReal
          (Real.exp ((t - s) * f ω) * mgf f μ s / mgf f μ t) := by
  sorry

/-- Pushforward of a tilted measure by a measurable map. -/
lemma map_tilted (g : Ω → ℝ) (Y : Ω → E) (hY : Measurable Y) :
    Measure.map Y (μ.tilted (t * g ·))
      = (Measure.tilted (Measure.map Y μ) (t * (fun y ↦ ∫⁻ ω in {ω | Y ω = y}, ENNReal.ofReal (g ω) ∂μ) ·)) := by
  sorry

/-- The tilted measure of an event with respect to `t * X` can be expressed in terms of the
    original probability and the mgf. -/
lemma tilted_mul_prob_event_eq
    (A : Set Ω) (hA : MeasurableSet A) :
    μ.tilted (t * X ·) A
      = ∫⁻ ω in A, ENNReal.ofReal (Real.exp (t * X ω)) ∂μ
          / ENNReal.ofReal (mgf X μ t) := by
  sorry

/-- The log of the density of the tilted measure w.r.t. the base measure is affine in the tilt
    parameter. -/
lemma log_density_tilted_affine
    (ht : t ∈ interior (integrableExpSet X μ))
    (s : ℝ) :
    (∫ ω, Real.log (Real.exp (s * X ω) / mgf X μ s) ∂μ)
      = s * ∫ ω, X ω ∂(μ.tilted (s * X ·)) - cgf X μ s := by
  sorry

/-- The mean under the tilted measure is a strictly increasing function of the tilt parameter
    for a non-degenerate `X`. -/
lemma integral_tilted_strictMono
    (hXnonconst : ∀ᵐ ω ∂μ, X ω ≠ X (Classical.choice inferInstance))
    (ht : t ∈ interior (integrableExpSet X μ)) :
    StrictMono fun r ↦ (μ.tilted (r * X ·))[X] := by
  sorry

/-- The variance under the tilted measure is strictly positive for a non-degenerate `X`. -/
lemma variance_tilted_pos_of_nonconst
    (ht : t ∈ interior (integrableExpSet X μ))
    (hXnonconst : ¬ (X =ᵐ[μ] fun _ ↦ (μ.tilted (t * X ·))[X])) :
    0 < Var[X; μ.tilted (t * X ·)] := by
  sorry

/-- An expression for the relative entropy between a tilted measure and the base measure. -/
lemma relativeEntropy_tilted
    (ht : t ∈ interior (integrableExpSet X μ)) :
    Measure.relativeEntropy (μ.tilted (t * X ·)) μ
      = t * (μ.tilted (t * X ·))[X] - cgf X μ t := by
  sorry

/-- Martingale property of the likelihood ratio process associated to the tilt. -/
lemma martingale_likelihood_ratio
    (F : ℕ → MeasurableSpace Ω)
    (hF : ∀ n, F n ≤ mΩ)
    (hF_mono : Monotone F)
    (Xn : ℕ → Ω → ℝ)
    (hXn : ∀ n, F n.Measurable (Xn n))
    (hExp : ∀ n, Integrable (fun ω ↦ exp (t * Xn n ω)) μ) :
    Martingale (fun n ω ↦ (∫ x, Real.exp (t * Xn n x) ∂μ)⁻¹ * Real.exp (t * Xn n ω)) F μ := by
  sorry

/-- The mean under the tilted measure can be expressed as a ratio of expectations. -/
lemma integral_tilted_ratio
    (ht : Integrable (fun ω ↦ exp (t * X ω)) μ)
    (hX : Integrable (fun ω ↦ X ω * exp (t * X ω)) μ) :
    (μ.tilted (t * X ·))[X]
      = (∫ ω, X ω * exp (t * X ω) ∂μ) / (∫ ω, exp (t * X ω) ∂μ) := by
  sorry

/-- The cumulant generating function is the supremum over affine functionals given by the Legendre
    transform of the log mgf. -/
lemma cgf_eq_sup_affine
    (ht : t ∈ interior (integrableExpSet X μ)) :
    cgf X μ t
      = sup (fun m : ℝ ↦ t * m - sup (fun λ : ℝ ↦ λ * m - cgf X μ λ)) := by
  sorry

/-- An alternative expression of `integrableExpSet` in terms of exponential integrability. -/
lemma integrableExpSet_iff :
    integrableExpSet X μ
      = { t : ℝ | Integrable (fun ω ↦ Real.exp (t * X ω)) μ } := by
  sorry

/-- The integrable exponential set is symmetric if `X` has a symmetric law under `μ`. -/
lemma integrableExpSet_symmetric
    (hSym : (Measure.map X μ) = Measure.map (fun x ↦ -x) (Measure.map X μ)) :
    integrableExpSet X μ = -integrableExpSet X μ := by
  sorry

/-- If `X` has sub-gaussian tails, then the integrable exponential set is all of `ℝ`. -/
lemma integrableExpSet_univ_of_subGaussian
    (K : ℝ)
    (hKpos : 0 < K)
    (hSubG : ∀ t : ℝ, |t| ≤ (1 : ℝ) → mgf X μ t ≤ Real.exp (K^2 * t^2)) :
    integrableExpSet X μ = (⊤ : Set ℝ) := by
  sorry

/-- The mgf is analytic on the interior of `integrableExpSet`. -/
lemma analyticOn_mgf :
    AnalyticOn ℝ (fun t ↦ mgf X μ t) (interior (integrableExpSet X μ)) := by
  sorry

/-- The cgf is analytic on the interior of `integrableExpSet`. -/
lemma analyticOn_cgf :
    AnalyticOn ℝ (fun t ↦ cgf X μ t) (interior (integrableExpSet X μ)) := by
  sorry

/-- The cgf is `C^∞` on the interior of `integrableExpSet`. -/
lemma contDiffOn_cgf :
    ContDiffOn ℝ ⊤ (fun t ↦ cgf X μ t) (interior (integrableExpSet X μ)) := by
  sorry

/-- Non-negativity of the second derivative of `cgf`. -/
lemma iteratedDeriv_two_cgf_nonneg
    (ht : t ∈ interior (integrableExpSet X μ)) :
    0 ≤ iteratedDeriv 2 (cgf X μ) t := by
  sorry

/-- Expression for the third derivative of `cgf` in terms of centered third moment under the
    tilted measure. -/
lemma iteratedDeriv_three_cgf_eq_third_central_moment_tilted
    (ht : t ∈ interior (integrableExpSet X μ)) :
    iteratedDeriv 3 (cgf X μ) t
      = (μ.tilted (t * X ·))[fun ω ↦ (X ω - (μ.tilted (t * X ·))[X])^3] := by
  sorry

/-- A version of Hölder's inequality that bounds the mgf of a sum of correlated random variables. -/
lemma mgf_sum_le_of_corr_bound
    (X Y : Ω → ℝ)
    (hX : t ∈ integrableExpSet X μ)
    (hY : t ∈ integrableExpSet Y μ)
    (hCov : |Covar X Y μ| ≤ C) :
    mgf (fun ω ↦ X ω + Y ω) μ t
      ≤ mgf X μ t * mgf Y μ t * Real.exp (C * t^2) := by
  sorry

/-- The mgf uniquely determines all moments when it is analytic in a neighborhood of the origin. -/
lemma moment_from_mgf
    (n : ℕ)
    (h0 : 0 ∈ interior (integrableExpSet X μ)) :
    (∫ ω, (X ω)^n ∂μ)
      = (deriv^[n] (fun t ↦ mgf X μ t) 0) := by
  sorry

/-- The empirical mgf converges almost surely to the true mgf under i.i.d. sampling. -/
lemma empirical_mgf_tendsto_ae
    {Ωs : Type*} [Fintype Ωs]
    (Xs : Ωs → Ω → ℝ)
    (hIID : ∀ i j, i ≠ j → IndepFun (Xs i) (Xs j) μ)
    (hIdent : ∀ i, Xs i =ᵐ[μ] X)
    (hExp : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    (∫ ω, (1 / (Fintype.card Ωs : ℝ)) *
        ∑ i, Real.exp (t * Xs i ω) ∂μ)
        →[atTop] mgf X μ t := by
  sorry

/-- Law of large numbers in cgf form for empirical averages of i.i.d. variables. -/
lemma cgf_empirical_average_tendsto
    (Xn : ℕ → Ω → ℝ)
    (hIID : i.i.d Xn μ)
    (hExp : ∀ t ∈ Icc (-1 : ℝ) 1,
      Integrable (fun ω ↦ Real.exp (t * Xn 0 ω)) μ) :
    Tendsto (fun n ↦ cgf (fun ω ↦ (1 / (n+1)) * ∑ i in Finset.range (n+1), Xn i ω) μ t)
      atTop
      (𝓝 (cgf (Xn 0) μ (t / (n+1)))) := by
  sorry

/-
  More generic inequalities and existence lemmas connecting integrability and mgf/cgf.
-/

/-- If `X` is bounded below, then the mgf is finite on a left half-line. -/
lemma integrableExpSet_of_bddBelow
    (hX : ∃ M, ∀ᵐ ω ∂μ, M ≤ X ω) :
    ∃ R : ℝ, Iic R ⊆ integrableExpSet X μ := by
  sorry

/-- If `X` is bounded above, then the mgf is finite on a right half-line. -/
lemma integrableExpSet_of_bddAbove
    (hX : ∃ M, ∀ᵐ ω ∂μ, X ω ≤ M) :
    ∃ R : ℝ, Ici (-R) ⊆ integrableExpSet X μ := by
  sorry

/-- Jensen's inequality for `cgf` under the base measure. -/
lemma cgf_Jensen
    (hX : Integrable X μ) :
    cgf X μ t ≥ t * (∫ ω, X ω ∂μ) := by
  sorry

/-- Hoeffding's lemma: sub-gaussian bound for bounded random variables using `cgf`. -/
lemma hoeffding_lemma
    (a b : ℝ)
    (horder : a ≤ b)
    (hX : ∀ᵐ ω ∂μ, a ≤ X ω ∧ X ω ≤ b) :
    cgf (fun ω ↦ X ω - (a + b)/2) μ t ≤ t^2 * (b - a)^2 / 8 := by
  sorry

/-- Cramer–Chernoff bound in terms of the cgf. -/
lemma large_deviation_upper_bound
    (a : ℝ)
    (ht : t > 0)
    (hExp : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    μ {ω | X ω ≥ a} ≤ Real.exp (-t * a + cgf X μ t) := by
  sorry

/-- Reverse Chernoff bound in terms of the cgf under some regularity assumptions. -/
lemma large_deviation_lower_bound
    (a : ℝ)
    (ht : t > 0)
    (hExp : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hVarPos : Var[X; μ] > 0) :
    Real.exp (-t * a + cgf X μ t) / 2 ≤ μ {ω | X ω ≥ a} := by
  sorry

/-- The mgf of a centered normal random variable with variance `σ^2` equals `exp (t^2 σ^2 / 2)`. -/
lemma mgf_gaussian
    (σ : ℝ)
    (hσpos : 0 < σ)
    (hX : IsGaussian μ X (0 : ℝ) σ) :
    mgf X μ t = Real.exp (t^2 * σ^2 / 2) := by
  sorry

/-- The cgf of a centered normal random variable with variance `σ^2` equals `t^2 σ^2 / 2`. -/
lemma cgf_gaussian
    (σ : ℝ)
    (hσpos : 0 < σ)
    (hX : IsGaussian μ X (0 : ℝ) σ) :
    cgf X μ t = t^2 * σ^2 / 2 := by
  sorry

/-- Subadditivity of `log ∘ mgf` for sums of independent random variables. -/
lemma log_mgf_add_le
    (X Y : Ω → ℝ)
    (hXY : IndepFun X Y μ)
    (htX : t ∈ integrableExpSet X μ)
    (htY : t ∈ integrableExpSet Y μ) :
    Real.log (mgf (fun ω ↦ X ω + Y ω) μ t)
      ≤ Real.log (mgf X μ t) + Real.log (mgf Y μ t) := by
  sorry

/-- If `cgf X μ` is finite in a neighborhood of zero and analytic, then `X` is uniquely determined
    (up to a.s. equality) by `cgf`. -/
lemma ae_eq_of_cgf_eq
    (Y : Ω → ℝ)
    (hX0 : 0 ∈ interior (integrableExpSet X μ))
    (hY0 : 0 ∈ interior (integrableExpSet Y μ))
    (hEq : ∀ᶠ t in 𝓝 (0 : ℝ), cgf X μ t = cgf Y μ t) :
    X =ᵐ[μ] Y := by
  sorry

/-- Uniform integrability of the family of tilted densities on compact subsets of the interior
    of the integrable exponential set. -/
lemma uniformIntegrable_tilted_on_compact
    (K : Set ℝ) (hKc : IsCompact K)
    (hK : K ⊆ interior (integrableExpSet X μ)) :
    UniformIntegrable (fun t ω ↦ Real.exp (t * X ω - cgf X μ t)) μ
      (𝓟 := {t | t ∈ K}) := by
  sorry

/-- Continuity of expectations under the tilted measures as a function of `t`. -/
lemma continuous_t_integral_tilted
    (g : Ω → ℝ)
    (hg : Integrable g μ)
    (hExp : ∀ t ∈ interior (integrableExpSet X μ),
      Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ContinuousOn (fun t ↦ ∫ ω, g ω ∂(μ.tilted (t * X ·)))
      (interior (integrableExpSet X μ)) := by
  sorry

/-- Differentiability of expectations under tilted measures with respect to the tilt parameter. -/
lemma differentiable_t_integral_tilted
    (g : Ω → ℝ)
    (hg : Integrable (fun ω ↦ g ω * X ω) μ)
    (hExp : ∀ t ∈ interior (integrableExpSet X μ),
      Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    DifferentiableOn ℝ
      (fun t ↦ ∫ ω, g ω ∂(μ.tilted (t * X ·)))
      (interior (integrableExpSet X μ)) := by
  sorry

/-- Expression for the derivative of expectations under tilted measures. -/
lemma deriv_integral_tilted
    (g : Ω → ℝ)
    (hg : Integrable (fun ω ↦ g ω * X ω) μ)
    (ht : t ∈ interior (integrableExpSet X μ)) :
    deriv (fun r ↦ ∫ ω, g ω ∂(μ.tilted (r * X ·))) t
      = Covar g X (μ.tilted (t * X ·)) := by
  sorry

/-- `integrableExpSet X μ` is convex. -/
lemma convex_integrableExpSet :
    Convex (integrableExpSet X μ) := by
  sorry

/-- `integrableExpSet X μ` is an interval (possibly infinite). -/
lemma integrableExpSet_isInterval :
    IsInterval (integrableExpSet X μ) := by
  sorry

/-- Non-emptiness of the interior of `integrableExpSet X μ` assuming some exponential integrability. -/
lemma interior_integrableExpSet_nonempty
    (ht : ∃ t ≠ 0, Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    (interior (integrableExpSet X μ)).Nonempty := by
  sorry

/-- Symmetry of `cgf` for symmetric random variables. -/
lemma cgf_neg_eq_cgf_of_symmetric
    (hSym : (Measure.map X μ) = Measure.map (fun x ↦ -x) (Measure.map X μ)) :
    cgf X μ (-t) = cgf X μ t := by
  sorry

/-- A uniform bound on `cgf` for bounded random variables. -/
lemma cgf_bound_of_bdd
    (hX : ∀ᵐ ω ∂μ, |X ω| ≤ M)
    (hM : 0 ≤ M) :
    |cgf X μ t| ≤ |t| * M := by
  sorry

/-- If the cgf exists on an open set containing zero, then the mgf is log-convex there. -/
lemma logConvexOn_mgf
    (U : Set ℝ) (hUo : IsOpen U)
    (h0U : (0 : ℝ) ∈ U)
    (hU : U ⊆ integrableExpSet X μ) :
    ConvexOn ℝ U (fun t ↦ Real.log (mgf X μ t)) := by
  sorry

/-- Convergence of cgfs implies convergence in distribution under suitable tightness assumptions. -/
lemma tendsto_inLaw_of_tendsto_cgf
    {Xn : ℕ → Ω → ℝ}
    (μn : ℕ → Measure Ω)
    (hcgf : ∀ t ∈ Ioo (-1 : ℝ) 1,
      Tendsto (fun n ↦ cgf (Xn n) (μn n) t) atTop (𝓝 (cgf X μ t)))
    (htight : Tight (fun n ↦ Measure.map (Xn n) (μn n))) :
    WeakConvergence (fun n ↦ Measure.map (Xn n) (μn n)) (Measure.map X μ) := by
  sorry