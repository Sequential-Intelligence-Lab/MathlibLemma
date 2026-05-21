import Mathlib

/-- A version of the Gamma integral on `ℝ≥0` with a power and exponential kernel. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_Ioi_nnreal
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    ∫ x : ℝ≥0, (x : ℝ) ^ q * Real.exp (-(x : ℝ) ^ p) =
      (1 / p) * Real.Gamma ((q + 1) / p) := by
  sorry

/-- A version of the Gamma integral on `(0,∞)` with absolute value in the power. -/
lemma Real.integral_abs_rpow_mul_exp_neg_rpow_Ioi
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    ∫ x in Set.Ioi (0 : ℝ), |x| ^ q * Real.exp (-(|x|) ^ p) =
      (1 / p) * Real.Gamma ((q + 1) / p) := by
  sorry

/-- A scaling lemma for `x ^ q * exp (-b * x ^ p)` under the change of variables `x = c * y`. -/
lemma Real.integral_scaling_rpow_mul_exp_neg_mul_rpow
    {p q b c : ℝ} (hp : 0 < p) (hb : 0 < b) (hc : 0 < c) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p) =
      c ^ (q + 1) * ∫ y in Set.Ioi (0 : ℝ), y ^ q * Real.exp (-b * (c ^ p) * y ^ p) := by
  sorry

/-- A version of the Gamma integral on the whole `ℝ` for an even integrand. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_univ_even
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    ∫ x : ℝ, |x| ^ q * Real.exp (-(|x|) ^ p) =
      2 * (1 / p) * Real.Gamma ((q + 1) / p) := by
  sorry

/-- Integrability on `ℝ` of `|x|^q * exp(-|x|^p)` under the Gamma conditions. -/
lemma Real.integrable_abs_rpow_mul_exp_neg_abs_rpow
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Integrable (fun x : ℝ => |x| ^ q * Real.exp (-(|x|) ^ p)) := by
  sorry

/-- Asymptotic decay of `x^q * exp(-x^p)` at `+∞`. -/
lemma Real.isLittleO_rpow_mul_exp_neg_rpow_atTop
    {p q : ℝ} (hp : 0 < p) :
    (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) =o[Filter.atTop]
      (fun x => Real.exp (-(x ^ (p / 2)))) := by
  sorry

/-- The Laplace transform of `x^q * exp(-x)` on `(0, ∞)`. -/
lemma Real.laplace_transform_rpow_exp_neg
    {q s : ℝ} (hq : -1 < q) (hs : 0 < s) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-x) * Real.exp (-s * x) =
      Real.Gamma (q + 1) / (1 + s) ^ (q + 1) := by
  sorry

/-- Differentiability in `q` of the parametric integral defining a generalized Gamma integral. -/
lemma Real.differentiable_param_integral_rpow_mul_exp
    {p : ℝ} (hp : 0 < p) :
    Differentiable ℝ (fun q : ℝ =>
      ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p))) := by
  sorry

/-- A relation between integrals of consecutive powers for the same exponential kernel. -/
lemma Real.integral_succ_rpow_mul_exp_neg_rpow_relation
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    (q + 1) *
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p)) =
      ∫ x in Set.Ioi (0 : ℝ), x ^ (q + 1) * p * x ^ (p - 1) * Real.exp (-(x ^ p)) := by
  sorry

/-- A monotonicity lemma in the exponent parameter `q` for the Gamma-type integral. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_mono_in_q
    {p q₁ q₂ : ℝ}
    (hp : 0 < p) (hq₁ : -1 < q₁) (hq₂ : -1 < q₂) (hle : q₁ ≤ q₂) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q₁ * Real.exp (-(x ^ p)) ≤
      ∫ x in Set.Ioi (0 : ℝ), x ^ q₂ * Real.exp (-(x ^ p)) := by
  sorry

/-- Strict positivity of the Gamma-type integral under the usual conditions. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_pos
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    0 < ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p)) := by
  sorry

/-- An equality between two parametric Gamma-type integrals on `(0,∞)`. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_eq
    {p₁ p₂ q₁ q₂ : ℝ} (hp₁ : 0 < p₁) (hp₂ : 0 < p₂)
    (hq₁ : -1 < q₁) (hq₂ : -1 < q₂)
    (hGamma : (1 / p₁) * Real.Gamma ((q₁ + 1) / p₁)
              = (1 / p₂) * Real.Gamma ((q₂ + 1) / p₂)) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q₁ * Real.exp (-(x ^ p₁)) =
      ∫ x in Set.Ioi (0 : ℝ), x ^ q₂ * Real.exp (-(x ^ p₂)) := by
  sorry

/-- An expression for `Gamma (k/p)` in terms of an integral of a monomial times an exponential. -/
lemma Real.Gamma_fractional_moment_integral
    {p k : ℝ} (hp : 0 < p) (hk : 0 < k) :
    Real.Gamma (k / p) =
      p / k * ∫ x in Set.Ioi (0 : ℝ), x ^ (k / p - 1) * Real.exp (-(x : ℝ)) := by
  sorry

/-- A relation between Gamma values at `(q + 1)/p` and `(q + p + 1)/p`. -/
lemma Real.Gamma_shifted_fraction
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Real.Gamma ((q + p + 1) / p) =
      ((q + 1) / p) * Real.Gamma ((q + 1) / p) := by
  sorry

/-- Non-negativity of the basic Gamma-type kernel. -/
lemma Real.rpow_mul_exp_neg_rpow_nonneg
    {p q : ℝ} (hp : 0 < p) :
    0 ≤ᵐ[Measure.restrict Measure.real (Set.Ioi (0 : ℝ))]
      (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) := by
  sorry

/-- Integrability on `(0,∞)` for a power times a Gaussian kernel. -/
lemma Real.integrable_rpow_mul_gaussian_Ioi
    {q : ℝ} :
    Integrable (fun x : ℝ => x ^ q * Real.exp (-(x ^ 2))) (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry

/-- Explicit expression of the integral of a power times a Gaussian on `(0,∞)`. -/
lemma Real.integral_rpow_mul_gaussian_Ioi
    {q : ℝ} (hq : -1 < q) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-x ^ 2) =
      (1 / 2) * Real.Gamma ((q + 1) / 2) := by
  sorry

/-- Gaussian integral over `ℝ` for a power times exponential. -/
lemma Real.integral_abs_rpow_mul_gaussian_univ
    {q : ℝ} (hq : -1 < q) :
    ∫ x : ℝ, |x| ^ q * Real.exp (-x ^ 2) =
      Real.Gamma ((q + 1) / 2) := by
  sorry

/-- Finiteness of the second moment of the Gamma-type density. -/
lemma Real.integrable_rpow_sq_mul_exp_neg_rpow
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Integrable (fun x : ℝ => x ^ (q + 2) * Real.exp (-(x ^ p)))
      (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry

/-- Positivity of `Gamma (x)` for `x > 0` re-expressed via an integral inequality. -/
lemma Real.Gamma_pos_of_integral
    {x : ℝ} (hx : 0 < x) :
    0 < ∫ t in Set.Ioi (0 : ℝ), t ^ (x - 1) * Real.exp (-t) := by
  sorry

/-- A Beta-Gamma relation in integral form on `(0,∞) × (0,∞)`. -/
lemma Real.integral_rpow_rpow_exp_neg_add
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫ x in Set.Ioi (0 : ℝ), ∫ y in Set.Ioi (0 : ℝ),
        x ^ (a - 1) * y ^ (b - 1) * Real.exp (-(x + y)) =
      Real.Gamma a * Real.Gamma b := by
  sorry

/-- Integrability of `‖x‖^q * exp (-‖x‖^p)` on `ℂ`. -/
lemma Complex.integrable_norm_rpow_mul_exp_neg_rpow
    {p q : ℝ} (hp : 1 ≤ p) (hq : -2 < q) :
    Integrable (fun x : ℂ => ‖x‖ ^ q * Real.exp (-‖x‖ ^ p)) := by
  sorry

/-- Non-negativity a.e. of the complex Gamma kernel. -/
lemma Complex.aestronglyMeasurable_norm_rpow_mul_exp_neg_rpow
    {p q : ℝ} :
    AEStronglyMeasurable (fun x : ℂ => ‖x‖ ^ q * Real.exp (-‖x‖ ^ p)) := by
  sorry

/-- Scaling in the parameter `b` for the complex norm kernel. -/
lemma Complex.integral_norm_rpow_mul_exp_neg_mul_rpow_scaling
    {p q b c : ℝ} (hp : 1 ≤ p) (hq : -2 < q) (hb : 0 < b) (hc : 0 < c) :
    ∫ x : ℂ, ‖x‖ ^ q * Real.exp (-b * ‖x‖ ^ p) =
      c ^ (q + 2) * ∫ y : ℂ, ‖y‖ ^ q * Real.exp (-b * c ^ p * ‖y‖ ^ p) := by
  sorry

/-- Integrability of `‖x‖^q * exp(-b‖x‖^p)` on `ℂ`. -/
lemma Complex.integrable_norm_rpow_mul_exp_neg_mul_rpow
    {p q b : ℝ} (hp : 1 ≤ p) (hq : -2 < q) (hb : 0 < b) :
    Integrable (fun x : ℂ => ‖x‖ ^ q * Real.exp (-b * ‖x‖ ^ p)) := by
  sorry

/-- A Gamma-type integral identity in dimension 2 from polar coordinates. -/
lemma Real.integral_radial_rpow_mul_exp_neg_rpow_R2
    {p q : ℝ} (hp : 1 ≤ p) (hq : -2 < q) :
    ∫ x : EuclideanSpace ℝ (Fin 2), ‖x‖ ^ q * Real.exp (-‖x‖ ^ p) =
      (2 * Real.pi / p) * Real.Gamma ((q + 2) / p) := by
  sorry

/-- Integrability of radial power times exponential kernels in `ℝ^n`. -/
lemma Real.integrable_radial_rpow_mul_exp_neg_rpow_Rn
    {p q : ℝ} {n : ℕ} (hp : 0 < p) (hq : (-(n : ℝ)) < q) :
    Integrable (fun x : EuclideanSpace ℝ (Fin n) =>
      ‖x‖ ^ q * Real.exp (-‖x‖ ^ p)) := by
  sorry

/-- A general `ℝ^n` Gamma-type integral in terms of the surface area of the sphere. -/
lemma Real.integral_radial_rpow_mul_exp_neg_rpow_Rn_formula
    {p q : ℝ} {n : ℕ} (hp : 0 < p) (hq : (-(n : ℝ)) < q) :
    ∃ C > (0 : ℝ), ∫ x : EuclideanSpace ℝ (Fin n),
        ‖x‖ ^ q * Real.exp (-‖x‖ ^ p) =
      C / p * Real.Gamma ((q + (n : ℝ)) / p) := by
  sorry

/-- Integrability on `ℝ` of `exp(-b * |x|^p)` for `b > 0`, `p > 0`. -/
lemma Real.integrable_exp_neg_mul_abs_rpow
    {p b : ℝ} (hp : 0 < p) (hb : 0 < b) :
    Integrable (fun x : ℝ => Real.exp (-b * |x| ^ p)) := by
  sorry

/-- The Fourier transform of `exp(-π x^2)` is itself. -/
lemma Real.fourier_exp_neg_pi_sq :
    FourierTransform.fourierIntegral (fun x : ℝ => Real.exp (-Real.pi * x ^ 2)) =
      fun ξ : ℝ => Real.exp (-Real.pi * ξ ^ 2) := by
  sorry

/-- L¹ integrability of `x^q * exp(-b * x^p)` on `(0,∞)` with respect to Lebesgue measure. -/
lemma Real.memLp_rpow_mul_exp_neg_mul_rpow_one
    {p q b : ℝ} (hp : 0 < p) (hq : -1 < q) (hb : 0 < b) :
    Memℒp (fun x : ℝ => x ^ q * Real.exp (-b * x ^ p))
      1 (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry

/-- L² integrability of `x^q * exp(-b * x^p)` on `(0,∞)` when `q` is sufficiently small. -/
lemma Real.memLp_rpow_mul_exp_neg_mul_rpow_two
    {p q b : ℝ} (hp : 0 < p) (hb : 0 < b) (hq : -1 < 2 * q) :
    Memℒp (fun x : ℝ => x ^ q * Real.exp (-b * x ^ p))
      2 (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry

/-- An asymptotic equivalence near `0` for the normalized Gamma kernel. -/
lemma Real.isEquivalent_near_zero_rpow_exp
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) ~[𝓝[>] 0]
      (fun x => x ^ q) := by
  sorry

/-- An asymptotic equivalence at `+∞` for the Gamma kernel and a pure exponential. -/
lemma Real.isEquivalent_atTop_exp_neg_rpow
    {p : ℝ} (hp : 0 < p) :
    (fun x : ℝ => Real.exp (-(x ^ p))) ~[Filter.atTop]
      (fun x => Real.exp (-x ^ (p / 2))) := by
  sorry

/-- A change of variables for integrals of radial functions on `ℂ` using polar coordinates. -/
lemma Complex.integral_radial_change_of_variables
    (f : ℝ → ℝ) :
    (∫ z : ℂ, f ‖z‖) =
      2 * Real.pi * ∫ r in Set.Ioi (0 : ℝ), r * f r := by
  sorry

/-- A version of the Laplace transform for a radial kernel on `ℂ`. -/
lemma Complex.laplace_transform_norm_rpow_exp_neg
    {p q : ℝ} (hp : 1 ≤ p) (hq : -2 < q) (s : ℝ) (hs : 0 < s) :
    ∫ z : ℂ, ‖z‖ ^ q * Real.exp (-‖z‖ ^ p) * Real.exp (-s * ‖z‖) =
      (2 * Real.pi / p) * Real.Gamma ((q + 2) / p) * (Real.Gamma (q + 2) / (s ^ (q + 2))) := by
  sorry

/-- An inequality comparing Gamma-values from an inequality of integrals. -/
lemma Real.Gamma_le_of_integral_le
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hint : ∀ t > 0, t ^ (a - 1) * Real.exp (-t) ≤ t ^ (b - 1) * Real.exp (-t)) :
    Real.Gamma a ≤ Real.Gamma b := by
  sorry

/-- A dominated convergence lemma specialized to Gamma-type integrals. -/
lemma Real.tendsto_integral_rpow_mul_exp_neg_rpow
    {p : ℝ} (hp : 0 < p) :
    Filter.Tendsto (fun q : ℝ =>
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p)))
      (Filter.atTop) (Filter.atTop) := by
  sorry

/-- The derivative in `b` of the integral `∫ x>0, x^q * exp(-b x^p)`. -/
lemma Real.hasDerivAt_integral_rpow_mul_exp_neg_mul_rpow_in_b
    {p q b : ℝ} (hp : 0 < p) (hq : -1 < q) (hb : 0 < b) :
    HasDerivAt
      (fun b : ℝ => ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p))
      (-(1 / p) * (q + 1) / p * b ^ (-((q + 1) / p) - 1) * Real.Gamma ((q + 1) / p))
      b := by
  sorry

/-- A bound on the tail of the Gamma kernel integral. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_Ioi_tail_estimate
    {p q R : ℝ} (hp : 0 < p) (hq : -1 < q) (hR : 1 ≤ R) :
    ∫ x in Set.Ioi R, x ^ q * Real.exp (-(x ^ p)) ≤
      Real.exp (-(R ^ p) / 2) * (1 + R ^ (q + 1)) := by
  sorry

/-- A version of the Gamma integral on a half-infinite interval with shift. -/
lemma Real.integral_rpow_mul_exp_neg_shifted
    {p q a : ℝ} (hp : 0 < p) (hq : -1 < q) (ha : 0 < a) :
    ∫ x in Set.Ioi a, (x - a) ^ q * Real.exp (-((x - a) ^ p)) =
      (1 / p) * Real.Gamma ((q + 1) / p) := by
  sorry

/-- A symmetry lemma for integrals involving `|x|^q * exp(-|x|^p)` on `ℝ`. -/
lemma Real.integral_symm_abs_rpow_mul_exp_neg_abs_rpow
    {p q : ℝ} (hp : 0 < p) :
    ∫ x : ℝ, |x| ^ q * Real.exp (-(|x|) ^ p) =
      2 * ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p)) := by
  sorry

/-- A formula for the moment generating function of a Gamma-distributed random variable. -/
lemma Real.integral_mgf_gamma_like
    {k θ t : ℝ} (hk : 0 < k) (hθ : 0 < θ) (ht : t < 1 / θ) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ (k - 1) * Real.exp (-x / θ) * Real.exp (t * x) =
      (1 - θ * t) ^ (-k) * Real.Gamma k := by
  sorry

/-- A relation between an integral on `ℝ` and its truncations for Gamma-type kernels. -/
lemma Real.integral_truncate_tendsto_rpow_mul_exp_neg_abs_rpow
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Filter.Tendsto
      (fun R : ℝ => ∫ x in Set.Icc (-R) R, |x| ^ q * Real.exp (-(|x|) ^ p))
      Filter.atTop
      (Filter.atTop.map (fun y => y)) := by
  sorry

/-- Expression of `Gamma (1/2)` by the Gaussian integral. -/
lemma Real.Gamma_one_half_eq_gaussian :
    Real.Gamma (1 / 2 : ℝ) =
      ∫ x : ℝ, Real.exp (-x ^ 2) := by
  sorry

/-- A comparison lemma between Gamma-type integrals with different exponents. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_le
    {p₁ p₂ q : ℝ} (hp₁ : 0 < p₁) (hp₂ : 0 < p₂) (hq : -1 < q) (hle : p₁ ≤ p₂) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p₂)) ≤
      ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p₁)) := by
  sorry

/-- Continuity in the parameter `p` of the Gamma-type integral on `(0,∞)`. -/
lemma Real.continuous_param_integral_rpow_mul_exp_neg_rpow
    (p0 : ℝ) (hp0 : 0 < p0) :
    ContinuousAt (fun p : ℝ =>
      ∫ x in Set.Ioi (0 : ℝ), x ^ (p0 - 1) * Real.exp (-(x ^ p))) p0 := by
  sorry

/-- A bound on the real Gamma function via Stirling-like inequality (weak). -/
lemma Real.Gamma_le_pow_mul_exp
    {x : ℝ} (hx : 1 ≤ x) :
    Real.Gamma x ≤ x ^ (x - 1 / 2) * Real.exp (-x) := by
  sorry

/-- A lower bound on the real Gamma function via a coarse inequality. -/
lemma Real.pow_mul_exp_le_Gamma
    {x : ℝ} (hx : 2 ≤ x) :
    x ^ (x - 1) * Real.exp (-x) ≤ Real.Gamma x := by
  sorry

/-- Asymptotic equivalence of `Gamma(x+1)` and `x^x * e^{-x} * sqrt(2πx)` at `+∞`. -/
lemma Real.isEquivalent_Gamma_add_one_stirling :
    (fun x : ℝ => Real.Gamma (x + 1)) ~[Filter.atTop]
      (fun x => Real.sqrt (2 * Real.pi * x) * x ^ x * Real.exp (-x)) := by
  sorry

/-- A Beta function rewritten directly as an integral over `(0,∞)` with Gamma kernel. -/
lemma Real.Beta_eq_integral_gamma_kernel
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Real.Beta a b =
      ∫ t in Set.Ioi (0 : ℝ),
        t ^ (a - 1) * Real.exp (-t) *
        (∫ s in Set.Ioi (0 : ℝ), s ^ (b - 1) * Real.exp (-s))⁻¹ := by
  sorry

/-- An integral identity for the product of two Gamma kernels via a convolution in `log`. -/
lemma Real.integral_convolution_gamma_kernels
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫ t in Set.Ioi (0 : ℝ),
      (∫ s in Set.Ioi (0 : ℝ),
        s ^ (a - 1) * (t / s) ^ (b - 1) * Real.exp (-s - t / s)) =
      Real.Gamma a * Real.Gamma b := by
  sorry

/-- A bound on `∫_0^∞ x^q e^{-x^p} dx` in terms of `Gamma`. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_bound
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    |∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p))| ≤
      (1 / p) * Real.Gamma ((q + 1) / p) := by
  sorry

/-- The complex Gamma kernel is radially symmetric. -/
lemma Complex.radial_symm_norm_rpow_mul_exp_neg_rpow
    {p q : ℝ} :
    (fun z : ℂ => ‖z‖ ^ q * Real.exp (-‖z‖ ^ p)) =
      fun z : ℂ => (fun r : ℝ => r ^ q * Real.exp (-(r ^ p))) ‖z‖ := by
  sorry

/-- A relation expressing the complex integral in terms of a real radial integral. -/
lemma Complex.integral_norm_kernel_eq_real_radial
    {p q : ℝ} (hp : 1 ≤ p) (hq : -2 < q) :
    ∫ z : ℂ, ‖z‖ ^ q * Real.exp (-‖z‖ ^ p) =
      2 * Real.pi * ∫ r in Set.Ioi (0 : ℝ), r ^ (q + 1) * Real.exp (-r ^ p) := by
  sorry

/-- A general substitution formula for polar coordinates in `ℂ` for scalar-valued integrands. -/
lemma Complex.integral_polarCoord_real
    (f : ℝ → ℝ) :
    ∫ z : ℂ, f ‖z‖ =
      ∫ r in Set.Ioi (0 : ℝ),
        ∫ θ in Set.Ioo (-Real.pi) Real.pi, r * f r := by
  sorry

/-- A version of polar coordinates with complex-valued integrands. -/
lemma Complex.integral_polarCoord_complex
    (f : ℝ → ℂ) :
    ∫ z : ℂ, f ‖z‖ =
      ∫ r in Set.Ioi (0 : ℝ),
        ∫ θ in Set.Ioo (-Real.pi) Real.pi, (r : ℂ) * f r := by
  sorry

/-- A Cauchy–Schwarz type inequality for the complex Gamma kernels. -/
lemma Complex.integral_norm_rpow_mul_exp_neg_rpow_cs
    {p q₁ q₂ : ℝ} (hp : 1 ≤ p) (hq₁ : -2 < q₁) (hq₂ : -2 < q₂) :
    (∫ z : ℂ, ‖z‖ ^ ((q₁ + q₂) / 2) * Real.exp (-‖z‖ ^ p)) ^ 2 ≤
      (∫ z : ℂ, ‖z‖ ^ q₁ * Real.exp (-‖z‖ ^ p)) *
      (∫ z : ℂ, ‖z‖ ^ q₂ * Real.exp (-‖z‖ ^ p)) := by
  sorry

/-- Integrability of `x^q * (1 + x)^(-a)` near `+∞` under balancing conditions. -/
lemma Real.integrable_rpow_mul_inv_rpow_atTop
    {q a : ℝ} (h : a > q + 1) :
    IntegrableAtFilter (fun x : ℝ => x ^ q * (1 + x) ^ (-a)) Filter.atTop := by
  sorry

/-- Integrability of a Gamma-type kernel near `0`. -/
lemma Real.integrable_rpow_exp_neg_rpow_atZero
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    IntegrableAtFilter (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) (Filter.nhdsWithin 0 (Set.Ioi 0)) := by
  sorry

/-- Integrability of a Gamma-type kernel near `+∞`. -/
lemma Real.integrable_rpow_exp_neg_rpow_atTop
    {p q : ℝ} (hp : 0 < p) :
    IntegrableAtFilter (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) Filter.atTop := by
  sorry

/-- A dominated convergence lemma for `b → ∞` in `∫ x>0, x^q e^{-b x^p}`. -/
lemma Real.tendsto_integral_rpow_exp_neg_mul_rpow_atTop_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Filter.Tendsto
      (fun b : ℝ =>
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p))
      Filter.atTop
      (Filter.pure 0) := by
  sorry

/-- A dominated convergence lemma for `b → 0+` in `∫ x>0, x^q e^{-b x^p}`. -/
lemma Real.tendsto_integral_rpow_exp_neg_mul_rpow_atZero_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Filter.Tendsto
      (fun b : ℝ =>
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p))
      (Filter.nhdsWithin 0 (Set.Ioi 0))
      (Filter.pure (∫ x in Set.Ioi (0 : ℝ), x ^ q)) := by
  sorry

/-- Integrability of `‖x‖^q * exp(-‖x‖^p)` over any finite-dimensional normed real vector space. -/
lemma Real.integrable_radial_rpow_exp_neg_rpow_finite_dim
    {p q : ℝ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (hp : 0 < p) (hq : -((FiniteDimensional.finrank ℝ E : ℝ)) < q) :
    Integrable (fun x : E => ‖x‖ ^ q * Real.exp (-‖x‖ ^ p)) := by
  sorry

/-- An expression of the integral of a radial function in a finite-dimensional space. -/
lemma Real.integral_radial_finite_dim
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (f : ℝ → ℝ) :
    ∃ C > (0 : ℝ),
      ∫ x : E, f ‖x‖ =
        C * ∫ r in Set.Ioi (0 : ℝ), r ^ (FiniteDimensional.finrank ℝ E - 1) * f r := by
  sorry

/-- A formula for the Laplace transform of a Gamma kernel in terms of the Gamma function. -/
lemma Real.laplace_transform_gamma_kernel
    {a θ s : ℝ} (ha : 0 < a) (hθ : 0 < θ) (hs : 0 < s) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ (a - 1) * Real.exp (-x / θ) * Real.exp (-s * x) =
      θ ^ a * Real.Gamma a / (1 + θ * s) ^ a := by
  sorry

/-- A complex version of the Gaussian moment integral. -/
lemma Complex.integral_norm_sq_exp_neg_norm_sq :
    ∫ z : ℂ, ‖z‖ ^ 2 * Real.exp (-‖z‖ ^ 2) =
      Real.pi := by
  sorry

/-- General complex Gaussian moment integral. -/
lemma Complex.integral_norm_rpow_exp_neg_norm_sq
    {q : ℝ} (hq : -2 < q) :
    ∫ z : ℂ, ‖z‖ ^ q * Real.exp (-‖z‖ ^ 2) =
      Real.pi * Real.Gamma ((q + 2) / 2) := by
  sorry

/-- Integrability of `‖x‖^q * exp(-‖x‖^2)` on a complex Hilbert space of finite dimension. -/
lemma Complex.integrable_norm_rpow_exp_neg_norm_sq_finite_dim
    {q : ℝ} {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [FiniteDimensional ℂ E] (hq : -((2 * FiniteDimensional.finrank ℂ E : ℝ)) < q) :
    Integrable (fun x : E => ‖x‖ ^ q * Real.exp (-‖x‖ ^ 2)) := by
  sorry

/-- A real-analytic dependence of `Γ((q+1)/p)` on `p` for `p>0`. -/
lemma Real.realAnalytic_Gamma_fraction_in_p
    (q : ℝ) :
    RealAnalyticOn ℝ (fun p : ℝ => Real.Gamma ((q + 1) / p)) (Set.Ioi 0) := by
  sorry

/-- A real-analytic dependence of `Γ((q+1)/p)` on `q` for `q>-1`. -/
lemma Real.realAnalytic_Gamma_fraction_in_q
    (p : ℝ) (hp : 0 < p) :
    RealAnalyticOn ℝ (fun q : ℝ => Real.Gamma ((q + 1) / p)) (Set.Ioi (-1)) := by
  sorry

/-- Hölder continuity of the map `q ↦ ∫ x>0, x^q e^{-x^p} dx` on compact subsets. -/
lemma Real.holder_integral_rpow_exp_neg_rpow_in_q
    {p : ℝ} (hp : 0 < p) :
    ∀ K : Set ℝ, IsCompact K → ∃ C α > 0,
      ∀ {q₁ q₂ ∈ K},
        |(∫ x in Set.Ioi (0 : ℝ), x ^ q₁ * Real.exp (-(x ^ p))) -
          (∫ x in Set.Ioi (0 : ℝ), x ^ q₂ * Real.exp (-(x ^ p)))|
        ≤ C * |q₁ - q₂| ^ α := by
  sorry

/-- A uniform bound of the Gamma-type integral on compacts in `p`. -/
lemma Real.bound_integral_rpow_exp_neg_rpow_on_compact_p
    {q : ℝ} (hq : -1 < q) :
    ∀ K : Set ℝ, IsCompact K → (0 : ℝ) < infᵢ (fun p : K => (p : ℝ)) →
      ∃ C, ∀ p ∈ K,
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ (p : ℝ))) ≤ C := by
  sorry

/-- A monotonicity in `b` of the integral of `x^q e^{-b x^p}`. -/
lemma Real.integral_rpow_exp_neg_mul_rpow_mono_in_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Monotone (fun b : ℝ =>
      ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p)) := by
  sorry

/-- A continuity in `b` of the integral of `x^q e^{-b x^p}`. -/
lemma Real.continuous_integral_rpow_exp_neg_mul_rpow_in_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Continuous (fun b : ℝ =>
      ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p)) := by
  sorry

/-- A complex-analytic dependence of the integral kernel in a strip of parameters. -/
lemma Complex.holomorphic_param_integral_norm_rpow_exp_neg
    {p : ℝ} (hp : 1 ≤ p) :
    ∀ (Ω : Set ℂ), IsOpen Ω →
      (∀ z ∈ Ω, -2 < z.re) →
      HolomorphicOn ℂ (fun z : ℂ =>
        ∫ x : ℂ, ‖x‖ ^ (z.re) * Real.exp (-‖x‖ ^ p)) Ω := by
  sorry