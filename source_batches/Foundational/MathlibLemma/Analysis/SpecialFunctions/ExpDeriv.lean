import Mathlib

theorem Complex.analyticOn_exp : AnalyticOn ℂ Complex.exp s := by
  sorry

theorem Complex.analyticOn_univ_exp : AnalyticOn ℂ Complex.exp univ := by
  sorry

theorem Complex.analyticAt_exp_iff {z : ℂ} :
    AnalyticAt ℂ Complex.exp z ↔ True := by
  sorry

theorem Complex.analyticOn_exp_compl {s : Set ℂ} :
    AnalyticOn ℂ Complex.exp sᶜ := by
  sorry

theorem Complex.analyticOn_exp_preimage_real {s : Set ℝ} :
    AnalyticOn ℂ Complex.exp (fun z => (Complex.exp z).re) ⁻¹' s := by
  sorry

theorem Complex.analyticOn_exp_preimage_imag {s : Set ℝ} :
    AnalyticOn ℂ Complex.exp (fun z => (Complex.exp z).im) ⁻¹' s := by
  sorry

theorem Complex.analyticOn_exp_mul {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) :
    AnalyticOn ℂ (fun z => Complex.exp (f z) * f z) s := by
  sorry

theorem Complex.analyticOn_exp_add_const {c : ℂ} :
    AnalyticOn ℂ (fun z => Complex.exp (z + c)) s := by
  sorry

theorem Complex.analyticOn_exp_sub_const {c : ℂ} :
    AnalyticOn ℂ (fun z => Complex.exp (z - c)) s := by
  sorry

theorem Complex.analyticOn_const_add_exp {c : ℂ} :
    AnalyticOn ℂ (fun z => c + Complex.exp z) s := by
  sorry

theorem Complex.analyticOn_const_mul_exp {c : ℂ} :
    AnalyticOn ℂ (fun z => c * Complex.exp z) s := by
  sorry

theorem Complex.analyticOn_exp_const_mul {c : ℂ} :
    AnalyticOn ℂ (fun z => Complex.exp (c * z)) s := by
  sorry

theorem Complex.analyticAt_const_mul_exp {c : ℂ} {z : ℂ} :
    AnalyticAt ℂ (fun w => c * Complex.exp w) z := by
  sorry

theorem Complex.analyticAt_exp_const_mul {c : ℂ} {z : ℂ} :
    AnalyticAt ℂ (fun w => Complex.exp (c * w)) z := by
  sorry

theorem Complex.analyticWithinAt_exp {s : Set ℂ} {z : ℂ} :
    AnalyticWithinAt ℂ Complex.exp s z := by
  sorry

theorem Complex.analyticWithinAt_const_mul_exp {c : ℂ} {s : Set ℂ} {z : ℂ} :
    AnalyticWithinAt ℂ (fun w => c * Complex.exp w) s z := by
  sorry

theorem Complex.analyticWithinAt_exp_const_mul {c : ℂ} {s : Set ℂ} {z : ℂ} :
    AnalyticWithinAt ℂ (fun w => Complex.exp (c * w)) s z := by
  sorry

theorem Complex.analyticOn_exp_image {s : Set ℂ} :
    AnalyticOn ℂ Complex.exp (Complex.exp '' s) := by
  sorry

theorem Complex.analyticOn_iterate_exp (n : ℕ) :
    AnalyticOn ℂ (fun z => (fun w => Complex.exp w)^[n] z) univ := by
  sorry

theorem Complex.isOpen_preimage_exp {s : Set ℂ} (hs : IsOpen s) :
    IsOpen (Complex.exp ⁻¹' s) := by
  sorry

theorem Complex.isClosed_preimage_exp {s : Set ℂ} (hs : IsClosed s) :
    IsClosed (Complex.exp ⁻¹' s) := by
  sorry

theorem Complex.exp_strictMonoOn_real :
    StrictMonoOn Complex.exp (Set.Icc (0 : ℂ) 1) := by
  sorry

theorem Complex.exp_lipschitzOnWith {K : ℝ} {s : Set ℂ}
    (hK : 0 ≤ K) :
    LipschitzOnWith K Complex.exp s := by
  sorry

theorem Complex.exp_uniformContinuousOn_compact {s : Set ℂ}
    (hs : IsCompact s) :
    UniformContinuousOn Complex.exp s := by
  sorry

theorem Complex.tendsto_exp_atTop_real :
    Filter.Tendsto (fun x : ℝ => Real.exp x) Filter.atTop Filter.atTop := by
  sorry

theorem Complex.tendsto_exp_atBot_real :
    Filter.Tendsto (fun x : ℝ => Real.exp x) Filter.atBot (𝓝 0) := by
  sorry

theorem Complex.differentiableOn_exp : DifferentiableOn ℂ Complex.exp s := by
  sorry

theorem Complex.differentiableOn_exp_univ : DifferentiableOn ℂ Complex.exp univ := by
  sorry

theorem Complex.differentiableWithinAt_exp {s : Set ℂ} {z : ℂ} :
    DifferentiableWithinAt ℂ Complex.exp s z := by
  sorry

theorem Complex.hasDerivWithinAt_exp {s : Set ℂ} {z : ℂ} :
    HasDerivWithinAt Complex.exp (Complex.exp z) s z := by
  sorry

theorem Complex.exp_hasFDerivAt_real (x : ℂ) :
    HasFDerivAt Complex.exp (Complex.exp x • (1 : ℂ →L[ℝ] ℂ)) x := by
  sorry

theorem Complex.hasDerivAt_exp_mul (x : ℂ) (c : ℂ) :
    HasDerivAt (fun z => Complex.exp (c * z)) (c * Complex.exp (c * x)) x := by
  sorry

theorem Complex.deriv_exp_mul (c : ℂ) :
    deriv (fun z => Complex.exp (c * z)) = fun z => c * Complex.exp (c * z) := by
  sorry

theorem Complex.deriv_const_mul_exp (c : ℂ) :
    deriv (fun z => c * Complex.exp z) = fun z => c * Complex.exp z := by
  sorry

theorem Complex.hasDerivAt_exp_add (x a : ℂ) :
    HasDerivAt (fun z => Complex.exp (z + a)) (Complex.exp (x + a)) x := by
  sorry

theorem Complex.deriv_exp_add (a : ℂ) :
    deriv (fun z => Complex.exp (z + a)) = fun z => Complex.exp (z + a) := by
  sorry

theorem Complex.hasDerivAt_exp_sub (x a : ℂ) :
    HasDerivAt (fun z => Complex.exp (z - a)) (Complex.exp (x - a)) x := by
  sorry

theorem Complex.deriv_exp_sub (a : ℂ) :
    deriv (fun z => Complex.exp (z - a)) = fun z => Complex.exp (z - a) := by
  sorry

theorem Complex.hasDerivAt_exp_neg (x : ℂ) :
    HasDerivAt (fun z => Complex.exp (-z)) (-Complex.exp (-x)) x := by
  sorry

theorem Complex.deriv_exp_neg :
    deriv (fun z => Complex.exp (-z)) = fun z => -Complex.exp (-z) := by
  sorry

theorem Complex.hasDerivAt_exp_comp_real (x : ℝ) :
    HasDerivAt (fun t : ℝ => Complex.exp (t : ℂ)) (Complex.exp x) x := by
  sorry

theorem Complex.differentiable_exp_comp_real :
    Differentiable ℝ (fun t : ℝ => Complex.exp (t : ℂ)) := by
  sorry

theorem Complex.differentiableAt_exp_comp_real (x : ℝ) :
    DifferentiableAt ℝ (fun t : ℝ => Complex.exp (t : ℂ)) x := by
  sorry

theorem Complex.deriv_exp_comp_real :
    deriv (fun t : ℝ => Complex.exp (t : ℂ)) = fun t => Complex.exp t := by
  sorry

theorem Complex.hasDerivAt_exp_im (x : ℝ) :
    HasDerivAt (fun t : ℝ => Complex.exp (Complex.I * t)) (Complex.I * Complex.exp (Complex.I * x)) x := by
  sorry

theorem Complex.deriv_exp_im :
    deriv (fun t : ℝ => Complex.exp (Complex.I * t)) =
      fun t => Complex.I * Complex.exp (Complex.I * t) := by
  sorry

theorem Complex.hasDerivAt_re_exp (x : ℂ) :
    HasDerivAt (fun z => (Complex.exp z).re) ((Complex.exp x).re) x := by
  sorry

theorem Complex.hasDerivAt_im_exp (x : ℂ) :
    HasDerivAt (fun z => (Complex.exp z).im) ((Complex.exp x).im) x := by
  sorry

theorem Complex.contDiff_re_exp {n} :
    ContDiff ℝ n fun z : ℂ => (Complex.exp z).re := by
  sorry

theorem Complex.contDiff_im_exp {n} :
    ContDiff ℝ n fun z : ℂ => (Complex.exp z).im := by
  sorry

theorem Complex.exp_ne_zero (z : ℂ) : Complex.exp z ≠ 0 := by
  sorry

theorem Complex.exp_injective_on_strip :
    Set.InjOn Complex.exp {z : ℂ | z.im ∈ Set.Ioc (-Real.pi) Real.pi} := by
  sorry

theorem Complex.exp_periodic_im :
    Function.Periodic (fun z : ℂ => Complex.exp z) (2 * Real.pi * Complex.I) := by
  sorry

theorem Complex.exp_eq_exp_iff_eq_add_period (z w : ℂ) :
    Complex.exp z = Complex.exp w ↔ ∃ k : ℤ, z = w + (2 * Real.pi * Complex.I) * k := by
  sorry

theorem Complex.exp_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ) :
    Complex.exp (∑ i in s, f i) =
      ∏ i in s, Complex.exp (f i) := by
  sorry

theorem Complex.exp_integral_deriv {γ : ℝ → ℂ}
    (hγ : Differentiable ℝ γ)
    (a b : ℝ) :
    Complex.exp (γ b) = Complex.exp (γ a) *
      Complex.exp (∫ t in a..b, deriv γ t) := by
  sorry

theorem Complex.exp_series_summable (z : ℂ) :
    Summable fun n : ℕ => z ^ n / Nat.factorial n := by
  sorry

theorem Complex.exp_eq_tsum (z : ℂ) :
    Complex.exp z = ∑' n : ℕ, z ^ n / Nat.factorial n := by
  sorry

theorem Complex.exp_real_im (x y : ℝ) :
    Complex.exp (x + Complex.I * y) =
      Real.exp x * (Real.cos y + Complex.I * Real.sin y) := by
  sorry

theorem Complex.norm_exp (z : ℂ) :
    ‖Complex.exp z‖ = Real.exp z.re := by
  sorry

theorem Complex.abs_exp (z : ℂ) :
    Complex.abs (Complex.exp z) = Real.exp z.re := by
  sorry

theorem Complex.arg_exp (z : ℂ) :
    Complex.arg (Complex.exp z) = z.im := by
  sorry

theorem Complex.exp_conj (z : ℂ) :
    Complex.exp (Complex.conj z) = Complex.conj (Complex.exp z) := by
  sorry

theorem Complex.exp_map_mul {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (f : E → ℂ) (x : E) :
    Complex.exp (f x) = (fun z => Complex.exp z) (f x) := by
  sorry

theorem Complex.hasDerivAt_exp_comp {f : ℂ → ℂ} {f' : ℂ} {x : ℂ}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun z => Complex.exp (f z)) (Complex.exp (f x) * f') x := by
  sorry

theorem Complex.iteratedDeriv_exp (n : ℕ) :
    iteratedDeriv n Complex.exp = Complex.exp := by
  sorry

theorem Complex.hasDerivAt_log_exp {z : ℂ} (hz : z ≠ 0) :
    HasDerivAt (fun w => Complex.log (Complex.exp w)) 1 z := by
  sorry

theorem Complex.hasDerivAt_exp_log {z : ℂ} (hz : z ≠ 0) :
    HasDerivAt (fun w => Complex.exp (Complex.log w)) (1 : ℂ) z := by
  sorry

theorem Complex.hasDerivAt_exp_pow (x : ℂ) (n : ℕ) :
    HasDerivAt (fun z => Complex.exp (z ^ n)) (n * x ^ (n - 1) * Complex.exp (x ^ n)) x := by
  sorry

theorem Complex.exp_boundedOn_closedBall {R : ℝ} :
    Bounded (Complex.exp '' Metric.closedBall (0 : ℂ) R) := by
  sorry

theorem Complex.exp_preimage_closedBall (R : ℝ) :
    Complex.exp ⁻¹' Metric.closedBall (0 : ℂ) R =
      {z : ℂ | Real.exp z.re ≤ R} := by
  sorry

theorem Complex.exp_preimage_ball (R : ℝ) :
    Complex.exp ⁻¹' Metric.ball (0 : ℂ) R =
      {z : ℂ | Real.exp z.re < R} := by
  sorry

theorem Complex.exp_preimage_real_interval (a b : ℝ) :
    Complex.exp ⁻¹' {z : ℂ | z.re ∈ Set.Icc a b} =
      {z : ℂ | z.re ∈ Set.Icc (Real.log a) (Real.log b)} := by
  sorry

theorem Real.analyticOn_exp : AnalyticOn ℝ Real.exp s := by
  sorry

theorem Real.analyticOn_univ_exp : AnalyticOn ℝ Real.exp univ := by
  sorry

theorem Real.analyticWithinAt_exp {s : Set ℝ} {x : ℝ} :
    AnalyticWithinAt ℝ Real.exp s x := by
  sorry

theorem Real.analyticAt_exp_iff {x : ℝ} :
    AnalyticAt ℝ Real.exp x ↔ True := by
  sorry

theorem Real.analyticOn_exp_const_mul {c : ℝ} :
    AnalyticOn ℝ (fun x => Real.exp (c * x)) s := by
  sorry

theorem Real.analyticOn_const_mul_exp {c : ℝ} :
    AnalyticOn ℝ (fun x => c * Real.exp x) s := by
  sorry

theorem Real.analyticOn_exp_add_const {c : ℝ} :
    AnalyticOn ℝ (fun x => Real.exp (x + c)) s := by
  sorry

theorem Real.analyticOn_exp_sub_const {c : ℝ} :
    AnalyticOn ℝ (fun x => Real.exp (x - c)) s := by
  sorry

theorem Real.differentiableOn_exp : DifferentiableOn ℝ Real.exp s := by
  sorry

theorem Real.differentiableOn_exp_univ : DifferentiableOn ℝ Real.exp univ := by
  sorry

theorem Real.differentiableWithinAt_exp {s : Set ℝ} {x : ℝ} :
    DifferentiableWithinAt ℝ Real.exp s x := by
  sorry

theorem Real.hasDerivWithinAt_exp {s : Set ℝ} {x : ℝ} :
    HasDerivWithinAt Real.exp (Real.exp x) s x := by
  sorry

theorem Real.hasDerivAt_exp_mul (x c : ℝ) :
    HasDerivAt (fun t => Real.exp (c * t)) (c * Real.exp (c * x)) x := by
  sorry

theorem Real.deriv_exp_mul (c : ℝ) :
    deriv (fun t => Real.exp (c * t)) = fun t => c * Real.exp (c * t) := by
  sorry

theorem Real.deriv_const_mul_exp (c : ℝ) :
    deriv (fun t => c * Real.exp t) = fun t => c * Real.exp t := by
  sorry

theorem Real.hasDerivAt_exp_add (x a : ℝ) :
    HasDerivAt (fun t => Real.exp (t + a)) (Real.exp (x + a)) x := by
  sorry

theorem Real.deriv_exp_add (a : ℝ) :
    deriv (fun t => Real.exp (t + a)) = fun t => Real.exp (t + a) := by
  sorry

theorem Real.hasDerivAt_exp_sub (x a : ℝ) :
    HasDerivAt (fun t => Real.exp (t - a)) (Real.exp (x - a)) x := by
  sorry

theorem Real.deriv_exp_sub (a : ℝ) :
    deriv (fun t => Real.exp (t - a)) = fun t => Real.exp (t - a) := by
  sorry

theorem Real.hasDerivAt_exp_neg (x : ℝ) :
    HasDerivAt (fun t => Real.exp (-t)) (-Real.exp (-x)) x := by
  sorry

theorem Real.deriv_exp_neg :
    deriv (fun t => Real.exp (-t)) = fun t => -Real.exp (-t) := by
  sorry

theorem Real.iteratedDeriv_exp_comp (n : ℕ) {f : ℝ → ℝ}
    (hf : ContDiff ℝ ⊤ f) :
    iteratedDeriv n (fun x => Real.exp (f x)) =
      fun x => (iteratedDeriv n f x) * Real.exp (f x) := by
  sorry

theorem Real.exp_strictMono : StrictMono Real.exp := by
  sorry

theorem Real.exp_surjective_on_Icc (a b : ℝ) :
    Set.SurjOn Real.exp (Set.Icc a b) (Set.Icc (Real.exp a) (Real.exp b)) := by
  sorry

theorem Real.exp_involutive_on_log_image :
    Function.LeftInverse Real.log Real.exp := by
  sorry

theorem Real.exp_tendsto_atTop :
    Filter.Tendsto Real.exp Filter.atTop Filter.atTop := by
  sorry

theorem Real.exp_tendsto_atBot :
    Filter.Tendsto Real.exp Filter.atBot (𝓝 0) := by
  sorry

theorem Real.summable_exp_series (x : ℝ) :
    Summable fun n : ℕ => x ^ n / Nat.factorial n := by
  sorry

theorem Real.exp_eq_tsum (x : ℝ) :
    Real.exp x = ∑' n : ℕ, x ^ n / Nat.factorial n := by
  sorry

theorem Real.exp_integrable_on_compact {a b : ℝ} :
    IntervalIntegrable Real.exp Measure.lebesgue a b := by
  sorry

theorem Real.integral_exp (a b : ℝ) :
    ∫ x in a..b, Real.exp x = Real.exp b - Real.exp a := by
  sorry

theorem Real.integral_mul_exp (a b c : ℝ) :
    ∫ x in a..b, Real.exp (c * x) =
      (Real.exp (c * b) - Real.exp (c * a)) / c := by
  sorry

theorem Real.exp_bound_sq' (x y : ℝ) (h : ‖y‖ ≤ 1) :
    ‖Real.exp (x + y)‖ ≤ Real.exp x * Real.exp 1 := by
  sorry

theorem Real.uniformContinuous_exp_on_compact {s : Set ℝ}
    (hs : IsCompact s) :
    UniformContinuousOn Real.exp s := by
  sorry

theorem Real.lipschitzOnWith_exp {K : ℝ} {s : Set ℝ}
    (hK : 0 ≤ K) :
    LipschitzOnWith K Real.exp s := by
  sorry
