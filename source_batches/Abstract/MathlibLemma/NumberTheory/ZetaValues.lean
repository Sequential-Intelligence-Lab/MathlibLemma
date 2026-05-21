import Mathlib

lemma bernoulliFun_add_int (k : ℕ) (x : ℝ) (m : ℤ) :
    bernoulliFun k (x + m) =
      (bernoulliFun k x + (ite (k = 1) (m : ℝ) 0)) := by
  sorry

lemma bernoulliFun_periodic (k : ℕ) (hk : k ≠ 1) :
    Function.Periodic (bernoulliFun k) 1 := by
  sorry

lemma bernoulliFun_integral_Icc (k : ℕ) (a b : ℝ) (h : b - a = 1) (hk : k ≠ 0) :
    ∫ x in a..b, bernoulliFun k x = 0 := by
  sorry

lemma bernoulliFun_L1_loc (k : ℕ) :
    MeasureTheory.AEStronglyMeasurable (fun x : ℝ => bernoulliFun k x) :=
by
  sorry

lemma bernoulliFun_hasDerivAt_real (k : ℕ) :
    HasDerivAt (bernoulliFun k) (fun x => k * bernoulliFun (k - 1) x) := by
  sorry

lemma bernoulliFun_hasDerivAt_complex (k : ℕ) :
    HasDerivAt (fun z : ℂ => (bernoulliFun k z.re)) (fun z => k * bernoulliFun (k - 1) z.re) := by
  sorry

lemma bernoulliFun_smooth (k : ℕ) :
    ContDiff ℝ ⊤ (fun x : ℝ => bernoulliFun k x) := by
  sorry

lemma bernoulliFun_comp_linear (k : ℕ) (a b : ℝ) :
    bernoulliFun k (a * b) =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval (a * b) := by
  sorry

lemma bernoulliFun_monotone_on_Icc_two (k : ℕ) (hk : 2 ≤ k) :
    MonoidHomClass.MonotoneOn (fun x : ℝ => bernoulliFun k x) (Set.Icc (0 : ℝ) 1) → False := by
  sorry

lemma bernoulliFun_bddBelow_Icc (k : ℕ) :
    ∀ a b : ℝ, a ≤ b → ∃ M, ∀ x ∈ Set.Icc a b, bernoulliFun k x ≥ M := by
  sorry

lemma bernoulliFun_bddAbove_Icc (k : ℕ) :
    ∀ a b : ℝ, a ≤ b → ∃ M, ∀ x ∈ Set.Icc a b, bernoulliFun k x ≤ M := by
  sorry

lemma bernoulliFun_continuous_at_int (k : ℕ) (hk : k ≠ 1) (m : ℤ) :
    ContinuousAt (bernoulliFun k) m := by
  sorry

lemma bernoulliFun_symm_half (k : ℕ) :
    bernoulliFun k (1 - (1 / 2 : ℝ)) = (-1 : ℝ)^k * bernoulliFun k (1/2) := by
  sorry

lemma bernoulliFun_reflection (k : ℕ) (x : ℝ) :
    bernoulliFun k (1 - x) =
      ((-1 : ℝ)^k * bernoulliFun k x + ite (k = 1) 1 0) := by
  sorry

lemma bernoulliFun_integral_mul_exp (k : ℕ) (t : ℝ) :
    ∫ x in 0..1, bernoulliFun k x * Real.exp (t * x) =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).evalDeriv (Real.exp t) := by
  sorry

lemma bernoulliFun_Lp (k : ℕ) (p : ℝ≥0∞) :
    Memℒp (fun x : ℝ => bernoulliFun k x) p := by
  sorry

lemma periodizedBernoulli_integral (k : ℕ) (hk : k ≠ 0) :
    ∫ x : 𝕌, periodizedBernoulli k x = 0 := by
  sorry

lemma periodizedBernoulli_L2 (k : ℕ) :
    Memℒp (fun x : 𝕌 => periodizedBernoulli k x) 2 := by
  sorry

lemma periodizedBernoulli_continuous_at (k : ℕ) (hk : k ≠ 1) (z : 𝕌) :
    ContinuousAt (periodizedBernoulli k) z := by
  sorry

lemma fourierCoeff_bernoulli_zero (k : ℕ) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) 0 =
      Complex.ofReal (∫ x in (0:ℝ)..1, bernoulliFun k x) := by
  sorry

lemma fourierCoeff_bernoulli_symm (k : ℕ) (n : ℤ) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) (-n) =
      (-1 : ℂ)^k * fourierCoeff ((↑) ∘ periodizedBernoulli k) n := by
  sorry

lemma bernoulliFourierCoeff_conj (k : ℕ) (n : ℤ) :
    Complex.conj (bernoulliFourierCoeff k n) = bernoulliFourierCoeff k (-n) := by
  sorry

lemma bernoulliFourierCoeff_decay (k : ℕ) :
    ∃ C, ∀ n : ℤ, n ≠ 0 → ‖bernoulliFourierCoeff k n‖ ≤ C / (‖(n:ℂ)‖^k) := by
  sorry

lemma zeta_even_eq_bernoulli' (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k))
      ((-1)^ (k+1) * 2^(2*k-1) * Real.pi^(2*k) * bernoulli (2*k) / (2*k)!) := by
  sorry

lemma hasSum_zeta_nat_Icc (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k))
      ((-1:ℝ)^(k+1) * (2:ℝ)^(2*k-1) * Real.pi^(2*k) * bernoulli (2*k) / (2*k)!) := by
  sorry

lemma hasSum_zeta_nat_complex (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℂ)^(2*k))
      ((-1:ℂ)^(k+1) * (2:ℂ)^(2*k-1) * (Complex.pi)^(2*k) *
        (algebraMap ℚ ℂ (bernoulli (2*k))) / (Nat.cast (2*k)!)) := by
  sorry

lemma hasSum_one_div_nat_pow_mul_sin_zero (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k+1) * Real.sin (0)) 0 := by
  sorry

lemma hasSum_one_div_nat_pow_mul_cos_pi (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k) * Real.cos (Real.pi * n))
      (-(2:ℝ)^(2*k-1) * Real.pi^(2*k) * bernoulli (2*k) / (2*k)!) := by
  sorry

lemma hasSum_one_div_nat_pow_mul_sin_pi_half (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k+1) * Real.sin (Real.pi * n / 2))
      ((-1 : ℝ)^(k+1) * (Real.pi)^(2*k+1) / 2 / (2*k+1)! *
        (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli (2*k+1))).eval (1/4)) := by
  sorry

lemma hasSum_one_div_nat_pow_mul_sin_symm (k : ℕ) (hk : k ≠ 0) (x : ℝ) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k+1) * Real.sin (2*Real.pi*n*(1-x)))
      ((-1 : ℝ)^(k+1) * (2*Real.pi)^(2*k+1) / 2 / (2*k+1)! *
        (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli (2*k+1))).eval (1-x)) := by
  sorry

lemma zeta_two_le_pi_sq (x : ℝ) :
    (∑' n : ℕ, (1 : ℝ) / (n+1)^2) ≤ Real.pi^2 := by
  sorry

lemma bernoulli_neg_one (k : ℕ) :
    bernoulliFun k (-1) =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval (-1) := by
  sorry

lemma bernoulliFun_int (k : ℕ) (m : ℤ) :
    bernoulliFun k m =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval m := by
  sorry

lemma bernoulliFun_rat (k : ℕ) (q : ℚ) :
    bernoulliFun k q =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval q := by
  sorry

lemma bernoulliFun_deriv_n (k : ℕ) (n : ℕ) :
    deriv^[n] (bernoulliFun (k+n)) = fun x => (k+n)! / k! * bernoulliFun k x := by
  sorry

lemma bernoulliFun_injective_even :
    Set.Infinite {k : ℕ | (Nat.even k ∧ bernoulliFun k 0 ≠ 0)} := by
  sorry

lemma bernoulliFun_zero_eq_one :
    bernoulliFun 0 = fun _ : ℝ => 1 := by
  sorry

lemma bernoulliFun_one_eq_id :
    bernoulliFun 1 = fun x : ℝ => x - 1/2 := by
  sorry

lemma bernoulliFun_two_eq_quadratic :
    bernoulliFun 2 = fun x : ℝ => x^2 - x + 1/6 := by
  sorry

lemma bernoulliFun_three_eq_cubic :
    bernoulliFun 3 = fun x : ℝ => x^3 - 3/2*x^2 + 1/2*x := by
  sorry

lemma bernoulliFun_four_eq_quartic :
    bernoulliFun 4 = fun x : ℝ => x^4 - 2*x^3 + x^2 - 1/30 := by
  sorry

lemma fourierCoeff_bernoulli_nonzero (k : ℕ) (hk : k ≠ 0) (n : ℤ) (hn : n ≠ 0) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n ≠ 0 := by
  sorry

lemma fourier_series_bernoulli_uniform_convergent (k : ℕ) (hk : k ≠ 1) :
    UniformConvergence (fun N : ℕ => fun x : 𝕌 =>
      ∑ n in Finset.Icc (- (N : ℤ)) N,
        fourierCoeff ((↑) ∘ periodizedBernoulli k) n * fourier n x)
      (fun x => (↑) (periodizedBernoulli k x)) := by
  sorry

lemma fourier_series_bernoulli_on_real (k : ℕ) (hk : k ≠ 1) (x : ℝ) (hx : x ∈ Set.Icc 0 1) :
    (↑ (periodizedBernoulli k (x : 𝕌)) : ℂ) =
      ∑' n : ℤ, fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n *
        fourier n (x : 𝕌) := by
  sorry

lemma hasSum_fourier_series_bernoulli_pointwise (k : ℕ) (hk : k ≠ 1) (x : ℝ)
    (hx : x ∈ Set.Ioc (0 : ℝ) 1) :
    HasSum (fun n : ℤ =>
      fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n * fourier n (x : 𝕌))
      (bernoulliFun k x) := by
  sorry

lemma summable_deriv_bernoulli_fourier (k : ℕ) (hk : 2 ≤ k) :
    Summable (fun n : ℤ => (n : ℂ) * bernoulliFourierCoeff k n) := by
  sorry

lemma bernoulliFun_mul_sin_integral (k : ℕ) (n : ℕ) :
    ∫ x in 0..1, bernoulliFun k x * Real.sin (2*Real.pi*n*x) = 0 := by
  sorry

lemma bernoulliFun_mul_cos_integral (k : ℕ) (n : ℕ) (h : n ≠ 0) :
    ∫ x in 0..1, bernoulliFun k x * Real.cos (2*Real.pi*n*x) =
      (Real.pi)^(k) * ((-1:ℝ)^(k+1) * (k)! /
        (2^(k-1) * (n:ℝ)^k)) := by
  sorry

lemma bernoulliFun_L2_norm (k : ℕ) :
    ∫ x in 0..1, (bernoulliFun k x)^2 =
      ∑' n : ℤ, ‖bernoulliFourierCoeff k n‖^2 := by
  sorry

lemma bernoulliFun_dist_periodic (k : ℕ) :
    ∀ x : ℝ, bernoulliFun k (x + 1) - bernoulliFun k x = ite (k = 1) 1 0 := by
  sorry

lemma bernoulliFun_isPoly (k : ℕ) :
    ∃ p : Polynomial ℝ, ∀ x, bernoulliFun k x = p.eval x := by
  sorry

lemma bernoulliFun_hasCompactSupport_iff :
    (∃ k, (bernoul liFun k).HasCompactSupport) ↔ False := by
  sorry

lemma bernoulliFun_bounded_atTop (k : ℕ) :
    (Filter.Tendsto (fun x : ℝ => bernoulliFun k x) Filter.atTop Filter.atTop) ∨
      (Filter.Tendsto (fun x : ℝ => bernoulliFun k x) Filter.atTop Filter.atBot) := by
  sorry

lemma bernoulliFun_deriv_eq_zero_iff (k : ℕ) :
    (∀ x, deriv (bernoulliFun k) x = 0) ↔ k ≤ 0 := by
  sorry

lemma bernoulliFun_even_or_odd (k : ℕ) :
    (∀ x, bernoulliFun k (-x) = bernoulliFun k x) ∨
      (∀ x, bernoulliFun k (-x) = - bernoulliFun k x) := by
  sorry

lemma bernoulliFun_even_iff :
    (∀ x, bernoulliFun 2 x = bernoulliFun 2 (-x)) := by
  sorry

lemma bernoulliFun_odd_iff :
    (∀ x, bernoulliFun 1 (-x) = - bernoulliFun 1 x) := by
  sorry

lemma bernoulli_polynomial_roots_bound (k : ℕ) :
    ∀ z : ℂ, z ∈ (Polynomial.map (algebraMap ℚ ℂ) (Polynomial.bernoulli k)).roots →
      ‖z‖ ≤ (k+1) := by
  sorry

lemma bernoulliFun_deriv_sign (k : ℕ) (hk : 2 ≤ k) :
    ∀ᶠ x in Filter.atTop, deriv (bernoulliFun k) x > 0 := by
  sorry

lemma bernoulliFun_strictMono_large (k : ℕ) (hk : 2 ≤ k) :
    ∃ R, StrictMonoOn (bernoulliFun k) (Set.Ici R) := by
  sorry

lemma hasSum_zeta_nat_strictMono (k : ℕ) (hk : k ≠ 0) :
    ∀ ⦃x y : ℝ⦄, x < y →
      (∑' n : ℕ, 1 / (n : ℝ)^(2*k) * Real.cos (2*Real.pi*n*x)) <
      (∑' n : ℕ, 1 / (n : ℝ)^(2*k) * Real.cos (2*Real.pi*n*y)) := by
  sorry

lemma hasSum_zeta_nat_continuous (k : ℕ) (hk : k ≠ 0) :
    Continuous (fun x : ℝ =>
      ∑' n : ℕ, 1 / (n : ℝ)^(2*k) * Real.cos (2*Real.pi*n*x)) := by
  sorry

lemma bernoulliFun_comp_circle (k : ℕ) :
    ∀ z : 𝕌, (periodizedBernoulli k z) =
      bernoulliFun k (Classical.choice (AddCircle.exists_sec (by decide) z)) := by
  sorry

lemma zeta_nat_injective :
    Function.Injective (fun k : ℕ => ∑' n : ℕ, (1 : ℝ) / (n : ℝ)^(2*k)) := by
  sorry

lemma bernoulli_even_values_nonzero (k : ℕ) (hk : k ≠ 0) :
    bernoulli (2*k) ≠ 0 := by
  sorry

lemma fourierCoeff_bernoulli_real (k : ℕ) (n : ℤ) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n =
      Complex.ofReal (∫ x in 0..1, bernoulliFun k x *
        Real.cos (2*Real.pi*(n:ℝ)*x)) +
      Complex.I * Complex.ofReal (∫ x in 0..1, bernoulliFun k x *
        Real.sin (2*Real.pi*(n:ℝ)*x)) := by
  sorry

lemma bernoulliFun_measurable (k : ℕ) :
    Measurable (fun x : ℝ => bernoulliFun k x) := by
  sorry

lemma bernoulliFun_intervalIntegrable (k : ℕ) (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => bernoulliFun k x) MeasureTheory.volume a b := by
  sorry

lemma bernoulliFun_bound_on_unit_interval (k : ℕ) :
    ∃ C > 0, ∀ x ∈ Set.Icc (0:ℝ) 1, |bernoulliFun k x| ≤ C := by
  sorry

lemma bernoulliFun_tendsto_atTop_ratio (k : ℕ) :
    Filter.Tendsto (fun x : ℝ => bernoulliFun k x / x^(k+1))
      Filter.atTop (Filter.principal {0}) := by
  sorry

lemma bernoulliFun_integral_sin_pow (k : ℕ) :
    ∫ x in 0..Real.pi, bernoulliFun k (x / (2*Real.pi)) * Real.sin x = 0 := by
  sorry

lemma bernoulliFun_integral_cos_pow (k : ℕ) :
    ∫ x in 0..Real.pi, bernoulliFun k (x / (2*Real.pi)) * Real.cos x =
      (-1)^k * (Real.pi)^k / (k+1) := by
  sorry

lemma bernoulli_zeta_relation (s : ℂ) (hs : 2 ≤ s.re) :
    ∑' n : ℕ, (1 : ℂ) / (n : ℂ)^s =
      - (2*Complex.pi)^s / Complex.Gamma s *
        (∑' k : ℕ, Complex.ofReal (bernoulli (2*k)) /
          (Complex.ofReal ((2*k)!)) / (2*k : ℂ - s)) := by
  sorry

lemma bernoulliFun_uniformContinuous_on_Icc (k : ℕ) (a b : ℝ) :
    UniformContinuousOn (fun x : ℝ => bernoulliFun k x) (Set.Icc a b) := by
  sorry

lemma bernoulliFun_Lipschitz_on_Icc (k : ℕ) (a b : ℝ) :
    ∃ K, LipschitzOnWith K (fun x : ℝ => bernoulliFun k x) (Set.Icc a b) := by
  sorry

lemma bernoulliFun_hasCompactsupport_iff_false (k : ℕ) :
    (HasCompactSupport (bernoulliFun k)) ↔ False := by
  sorry

lemma zeta_two_series_pos :
    (0 : ℝ) < ∑' n : ℕ, (1 : ℝ) / (n+1)^2 := by
  sorry

lemma fourierCoeff_bernoulli_asymptotic (k : ℕ) :
    Asymptotics.IsBigO Filter.atTop
      (fun n : ℕ => fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) (n : ℤ))
      (fun n : ℕ => 1 / (n : ℂ)^k) := by
  sorry

lemma bernoulliFun_comp_fractionalPart (k : ℕ) :
    bernoulliFun k ∘ Real.fract = bernoulliFun k := by
  sorry

lemma bernoulliFun_zero_iff_const (f : ℝ → ℝ) :
    (∃ k, f = bernoulliFun k) → (∀ x, deriv f x = 0) → ∀ x, f x = f 0 := by
  sorry

lemma bernoulliFun_integral_pow (k : ℕ) (m : ℕ) :
    ∫ x in 0..1, bernoulliFun k x * x^m =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).evalDeriv
        (1 / (m+1 : ℝ)) := by
  sorry

lemma bernoulliFun_integral_abs (k : ℕ) :
    ∫ x in 0..1, |bernoulliFun k x| < ∞ := by
  sorry

lemma bernoulliFun_sum_shift (k : ℕ) (N : ℕ) :
    (∑ n in Finset.range N, bernoulliFun k ((n : ℝ)/N)) =
      (N^(1-k) * (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval 1) := by
  sorry

lemma bernoulliFun_sum_periodic (k : ℕ) (N : ℕ) :
    (∑ n in Finset.range N, bernoulliFun k (x + n)) =
      N * bernoulliFun k x + (ite (k = 1) (N*(N-1)/2 : ℝ) 0) := by
  sorry