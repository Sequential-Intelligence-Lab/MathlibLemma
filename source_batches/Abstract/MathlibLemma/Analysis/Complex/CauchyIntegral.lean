import Mathlib

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/

lemma Complex.integral_boundary_rect_eq_integral_top_sub_bottom
    (f : ℂ → E) (z w : ℂ) :
    (∫ x : ℝ in z.re..w.re, f (x + z.im * Complex.I))
      - (∫ x : ℝ in z.re..w.re, f (x + w.im * Complex.I))
      + Complex.I • (∫ y : ℝ in z.im..w.im, f (w.re + y * Complex.I))
      - Complex.I • (∫ y : ℝ in z.im..w.im, f (z.re + y * Complex.I))
    =
    (∫ x : ℝ in z.re..w.re, f (x + z.im * Complex.I))
      - (∫ x : ℝ in z.re..w.re, f (x + w.im * Complex.I))
      + Complex.I • (∫ y : ℝ in z.im..w.im, f (w.re + y * Complex.I))
      - Complex.I • (∫ y : ℝ in z.im..w.im, f (z.re + y * Complex.I)) :=
by
  sorry

lemma Complex.integral_boundary_rect_eq_integral_over_boundary
    (f : ℂ → E) (z w : ℂ) :
    (∫ x : ℝ in z.re..w.re, f (x + z.im * Complex.I))
      - (∫ x : ℝ in z.re..w.re, f (x + w.im * Complex.I))
      + Complex.I • (∫ y : ℝ in z.im..w.im, f (w.re + y * Complex.I))
      - Complex.I • (∫ y : ℝ in z.im..w.im, f (z.re + y * Complex.I))
    =
    ∮ z' in Complex.rectangle z w, f z' :=
by
  sorry

lemma Complex.integral_boundary_rect_conj_symm
    (f : ℂ → E) (z w : ℂ) :
    (∫ x : ℝ in z.re..w.re, f (x + z.im * Complex.I)) =
      (∫ x : ℝ in z.re..w.re, f (Complex.conj x + z.im * Complex.I)) :=
by
  sorry

lemma Complex.circleIntegral_smul_comm (c : ℂ) (f : ℂ → E) (z₀ : ℂ) (R : ℝ) :
    (∮ z in Complex.circle z₀ R, c • f z) = c • ∮ z in Complex.circle z₀ R, f z :=
by
  sorry

lemma Complex.circleIntegral_sub_center_inv_smul_isometry
    (f : ℂ → E) (c z₀ : ℂ) (R : ℝ) (h : Isometry fun z : ℂ => z + c) :
    (∮ z in Complex.circle z₀ R, (z - c)⁻¹ • f z)
      =
      ∮ z in Complex.circle (z₀ + c) R, (z - (c + c))⁻¹ • f (z - c) :=
by
  sorry

lemma Complex.circleIntegral_eq_of_eq_on_sphere
    {f g : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 ≤ R)
    (hfg : EqOn f g (Metric.sphere c R)) :
    (∮ z in Complex.circle c R, f z) = ∮ z in Complex.circle c R, g z :=
by
  sorry

lemma Complex.circleIntegral_sub_center_inv_smul_eq_zero_of_orthogonal
    (f : ℂ → ℂ) (c : ℂ) (R : ℝ)
    (h : ∀ z, f z ⟂ (z - c)) :
    ∮ z in Complex.circle c R, (z - c)⁻¹ * f z = 0 :=
by
  sorry

lemma Complex.circleIntegral_pow_sub_center
    (c : ℂ) (R : ℝ) (n : ℕ) (hR : 0 < R) :
    ∮ z in Complex.circle c R, (z - c) ^ n = 0 :=
by
  sorry

lemma Complex.circleIntegral_inv_pow_sub_center
    (c : ℂ) (R : ℝ) (n : ℕ) (hR : 0 < R) :
    ∮ z in Complex.circle c R, (z - c) ^ (-(n + 2 : ℤ)) = 0 :=
by
  sorry

lemma Complex.circleIntegral_one_div_sub_center (c : ℂ) (R : ℝ) (hR : 0 < R) :
    ∮ z in Complex.circle c R, (1 / (z - c)) = (2 * Real.pi * Complex.I) :=
by
  sorry

lemma Complex.circleIntegral_one_div_sub_center_pow_succ
    (c : ℂ) (R : ℝ) (n : ℕ) (hR : 0 < R) :
    ∮ z in Complex.circle c R, (1 / (z - c) ^ (n + 2)) = 0 :=
by
  sorry

lemma Complex.circleIntegral_deriv_eq_zero
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hf : ∀ z ∈ Metric.ball c R, HasDerivAt f 0 z) :
    ∮ z in Complex.circle c R, deriv f z = 0 :=
by
  sorry

lemma Complex.circleIntegral_const_sub_inv
    (c w : ℂ) (R : ℝ) :
    ∮ z in Complex.circle c R, (z - w)⁻¹ = ∮ z in Complex.circle 0 R, (z - (w - c))⁻¹ :=
by
  sorry

lemma Complex.circleIntegral_translate
    (f : ℂ → E) (c : ℂ) (R : ℝ) (a : ℂ) :
    ∮ z in Complex.circle c R, f (z + a)
      =
      ∮ z in Complex.circle (c + a) R, f z :=
by
  sorry

lemma Complex.circleIntegral_rotate
    (f : ℂ → E) (c : ℂ) (R : ℝ) (θ : ℝ) :
    ∮ z in Complex.circle c R, f (Complex.exp (θ * Complex.I) * (z - c) + c)
      =
      ∮ z in Complex.circle c R, f z :=
by
  sorry

lemma Complex.circleIntegral_conj_symm (f : ℂ → E) (c : ℂ) (R : ℝ) :
    ∮ z in Complex.circle c R, f (Complex.conj z)
      =
      ∮ z in Complex.circle (Complex.conj c) R, f z :=
by
  sorry

lemma Complex.circleIntegral_norm_le_mul_norm
    (f : ℂ → E) (c : ℂ) (R : ℝ) :
    ‖∮ z in Complex.circle c R, f z‖ ≤ (2 * Real.pi * |R|) * (⨆ z ∈ Metric.sphere c R, ‖f z‖) :=
by
  sorry

lemma Complex.circleIntegral_map_linearIsometry
    (L : E →ₗᵢ[ℂ] F) (f : ℂ → E) (c : ℂ) (R : ℝ) :
    ∮ z in Complex.circle c R, L (f z)
      =
      L (∮ z in Complex.circle c R, f z) :=
by
  sorry

lemma Complex.circleIntegral_zero_of_holomorphic_on_punctured_disk
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hf : AnalyticOn ℂ f {z | z ≠ c})
    (h_growth : ∀ᶠ z in atTop, ‖f z‖ ≤ ‖z‖⁻¹) :
    ∮ z in Complex.circle c R, f z = 0 :=
by
  sorry

/-! #### Basic lemmas about balls, spheres, and closed balls in ℂ -/

lemma Complex.mem_ball_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.ball c r ↔ Complex.abs (z - c) < r :=
by
  sorry

lemma Complex.mem_closedBall_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.closedBall c r ↔ Complex.abs (z - c) ≤ r :=
by
  sorry

lemma Complex.mem_sphere_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.sphere c r ↔ Complex.abs (z - c) = r :=
by
  sorry

lemma Complex.closedBall_subset_Annulus {c : ℂ} {r R : ℝ}
    (hr : 0 ≤ r) (hR : r ≤ R) :
    Metric.closedBall c r ⊆ {z : ℂ | Complex.abs (z - c) ≤ R} :=
by
  sorry

lemma Complex.sphere_subset_annulus {c : ℂ} {r R : ℝ}
    (hR : r ≤ R) :
    Metric.sphere c r ⊆ {z : ℂ | Complex.abs (z - c) ≤ R} :=
by
  sorry

lemma Complex.sphere_subset_compl_closedBall {c : ℂ} {r R : ℝ}
    (hrR : r > R) :
    Metric.sphere c r ⊆ (Metric.closedBall c R)ᶜ :=
by
  sorry

lemma Complex.ball_realSubring_subset {c : ℝ} {r : ℝ} :
    (Subtype.val ⁻¹' (Metric.ball (c : ℂ) r) : Set ℝ) ⊆ Metric.ball c r :=
by
  sorry

lemma Complex.closedBall_realSubring_subset {c : ℝ} {r : ℝ} :
    (Subtype.val ⁻¹' (Metric.closedBall (c : ℂ) r) : Set ℝ) ⊆ Metric.closedBall c r :=
by
  sorry

/-! #### Misc complex / real-analytic relationships -/

lemma Complex.realDifferentiable_on_iff {f : ℂ → E} {s : Set ℂ} :
    DifferentiableOn ℝ f s ↔
      (∀ z ∈ s, HasFDerivAt f (fderiv ℝ f z) z) :=
by
  sorry

lemma Complex.differentiableOn_iff_real_and_cr
    {f : ℂ → ℂ} {s : Set ℂ} :
    DifferentiableOn ℂ f s
      ↔ DifferentiableOn ℝ f s ∧
          (∀ z ∈ s, Complex.conj (deriv f z) = 0) :=
by
  sorry

lemma Complex.analyticOn_iff_real_analytic_and_cr
    {f : ℂ → ℂ} {s : Set ℂ} (hs : IsOpen s) :
    AnalyticOn ℂ f s
      ↔ AnalyticOn ℝ f s ∧
          (∀ z ∈ s, Complex.conj (deriv f z) = 0) :=
by
  sorry

lemma Complex.analyticOn_of_real_analytic
    {f : ℂ → ℂ} {s : Set ℂ}
    (hs : IsOpen s)
    (hf : AnalyticOn ℝ f s)
    (hcr : ∀ z ∈ s, Complex.conj (deriv f z) = 0) :
    AnalyticOn ℂ f s :=
by
  sorry

lemma Complex.deriv_mul_conj_eq_zero_of_holomorphic {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) :
    ∀ᵐ z in Measure.restrict Measure.volume s,
      deriv (fun z => f z * Complex.conj z) z = 0 :=
by
  sorry

lemma Complex.deriv_conj_mul_eq_zero_of_holomorphic {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) :
    ∀ᵐ z in Measure.restrict Measure.volume s,
      deriv (fun z => Complex.conj (f z) * z) z = Complex.conj (deriv f z) * z :=
by
  sorry

/-! #### Relationships between various notions of analyticity and differentiability -/

lemma AnalyticOn.comp_complexOfReal
    {f : ℂ → E} {s : Set ℝ}
    (hf : AnalyticOn ℂ f (Complex.ofReal ⁻¹' (s.map (fun x => (x : ℂ))))) :
    AnalyticOn ℝ (fun x => f x) s :=
by
  sorry

lemma AnalyticOn.comp_real_to_complex
    {f : ℝ → E} {s : Set ℝ}
    (hf : AnalyticOn ℝ f s) :
    AnalyticOn ℂ (fun z : ℂ => f z.re) {z : ℂ | z.re ∈ s} :=
by
  sorry

lemma AnalyticOn.comp_im
    {f : ℝ → E} {s : Set ℝ}
    (hf : AnalyticOn ℝ f s) :
    AnalyticOn ℂ (fun z : ℂ => f z.im) {z : ℂ | z.im ∈ s} :=
by
  sorry

lemma Complex.analyticAt_restrictScalars
    {f : ℂ → E} {z : ℂ}
    (hf : AnalyticAt ℂ f z) :
    AnalyticAt ℝ f z :=
by
  sorry

lemma Complex.analyticAt_of_restrictScalars
    {f : ℂ → E} {z : ℂ}
    (hf : AnalyticAt ℝ f z)
    (hCR : ∀ᶠ w in 𝓝 z, Complex.conj (deriv f w) = 0) :
    AnalyticAt ℂ f z :=
by
  sorry

lemma Complex.analyticOn_restrictScalars
    {f : ℂ → E} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) :
    AnalyticOn ℝ f s :=
by
  sorry

lemma Complex.analyticOn_of_restrictScalars
    {f : ℂ → E} {s : Set ℂ}
    (hf : AnalyticOn ℝ f s)
    (hCR : ∀ z ∈ s, Complex.conj (deriv f z) = 0) :
    AnalyticOn ℂ f s :=
by
  sorry

/-! #### Cardinality / countability lemmas around exceptional sets -/

lemma Set.Countable.image_of_analytic_zeroSet
    {f : ℂ → ℂ} (hf : AnalyticOn ℂ f Set.univ)
    (hne : f ≠ 0) :
    (f ⁻¹' {0}).Countable :=
by
  sorry

lemma Set.Countable.preimage_analytic_zeroSet
    {f : ℂ → E} {g : E → ℂ}
    (hf : AnalyticOn ℂ f Set.univ)
    (hg : Continuous g)
    (hcomp : AnalyticOn ℂ (fun z => g (f z)) Set.univ)
    (hne : (fun z => g (f z)) ≠ 0) :
    ((fun z => g (f z)) ⁻¹' {0}).Countable :=
by
  sorry

lemma Set.Countable.preimage_analytic_isClosedSet
    {f : ℂ → ℂ} (hf : AnalyticOn ℂ f Set.univ)
    (s : Set ℂ) (hs : IsClosed s) (hs' : s ≠ Set.univ) :
    (f ⁻¹' s).Countable :=
by
  sorry

lemma Set.Countable.preimage_analytic_fiber
    {f : ℂ → ℂ} (hf : AnalyticOn ℂ f Set.univ)
    (a : ℂ) :
    (f ⁻¹' {a}).Countable :=
by
  sorry

lemma Set.Countable.preimage_analytic_fiber_sub
    {f : ℂ → ℂ} (hf : AnalyticOn ℂ f Set.univ)
    (g : ℂ → ℂ) (hg : AnalyticOn ℂ g Set.univ) (hne : f ≠ g) :
    ({z | f z = g z}).Countable :=
by
  sorry

/-! #### Integration / measurability lemmas on ℂ -/

lemma Complex.measurable_re_prod_im :
    Measurable fun z : ℂ => (z.re, z.im) :=
by
  sorry

lemma Complex.measurable_add_real_smul_I :
    Measurable fun p : ℝ × ℝ => (p.1 + p.2 * Complex.I) :=
by
  sorry

lemma Complex.ae_eq_of_integral_circle_eq_zero
    {f : ℂ → ℂ}
    (hf : LocallyIntegrable f)
    (h : ∀ c R, 0 < R → (∮ z in Complex.circle c R, f z) = 0) :
    f =ᵐ[Measure.volume] 0 :=
by
  sorry

lemma Complex.integrableOn_closedBall_of_integrableOn_annulus
    {f : ℂ → E} {c : ℂ} {R r : ℝ}
    (hr : 0 < r) (hR : r ≤ R)
    (hf : IntegrableOn f (Metric.closedBall c R \ Metric.ball c r)) :
    IntegrableOn f (Metric.closedBall c R) :=
by
  sorry

lemma Complex.integrableOn_annulus_of_integrableOn_ball_diff
    {f : ℂ → E} {c : ℂ} {R r : ℝ}
    (hr : 0 < r) (hR : r ≤ R)
    (hf₁ : IntegrableOn f (Metric.ball c R))
    (hf₂ : IntegrableOn f (Metric.ball c r)) :
    IntegrableOn f (Metric.ball c R \ Metric.closedBall c r) :=
by
  sorry

lemma Complex.integrableOn_circle_of_continuousAt
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 ≤ R)
    (hf : ContinuousOn f (Metric.sphere c R)) :
    ∀ᶠ θ in Measure.ae, Integrable fun t => f (Complex.circleMap c R t) :=
by
  sorry

lemma Complex.integrable_circle_smul
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : Integrable (fun t : ℝ => f (Complex.circleMap c R t))) (a : ℂ) :
    Integrable (fun t : ℝ => a • f (Complex.circleMap c R t)) :=
by
  sorry

/-! #### Power series / Cauchy representation lemmas -/

lemma Complex.cauchyPowerSeries_radius_eq
    (f : ℂ → E) (c : ℂ) (R : ℝ≥0) (S : ℝ≥0) :
    Complex.cauchyPowerSeries f c R =
      Complex.cauchyPowerSeries f c S :=
by
  sorry

lemma Complex.cauchyPowerSeries_add
    (f g : ℂ → E) (c : ℂ) (R : ℝ≥0) :
    Complex.cauchyPowerSeries (fun z => f z + g z) c R
      =
      Complex.cauchyPowerSeries f c R + Complex.cauchyPowerSeries g c R :=
by
  sorry

lemma Complex.cauchyPowerSeries_smul
    (f : ℂ → E) (c : ℂ) (R : ℝ≥0) (a : ℂ) :
    Complex.cauchyPowerSeries (fun z => a • f z) c R
      =
      a • Complex.cauchyPowerSeries f c R :=
by
  sorry

lemma Complex.cauchyPowerSeries_comp_linear
    (f : ℂ → E) (c : ℂ) (R : ℝ≥0) (L : E →L[ℂ] F) :
    Complex.cauchyPowerSeries (fun z => L (f z)) c R
      =
      L ∘ₗ[ℂ] Complex.cauchyPowerSeries f c R :=
by
  sorry

lemma Complex.cauchyPowerSeries_zero
    (c : ℂ) (R : ℝ≥0) :
    Complex.cauchyPowerSeries (fun _ : ℂ => (0 : E)) c R = 0 :=
by
  sorry

lemma Complex.cauchyPowerSeries_const
    (c : ℂ) (R : ℝ≥0) (y : E) :
    Complex.cauchyPowerSeries (fun _ : ℂ => y) c R 0 = (2 * Real.pi * Complex.I : ℂ)⁻¹ • y :=
by
  sorry

/-! #### Higher derivatives and Cauchy-type bounds -/

lemma Complex.iteratedDeriv_norm_le_of_sup_circle
    {f : ℂ → E} {c : ℂ} {R : ℝ} (n : ℕ)
    (h0 : 0 < R)
    (hf : ContinuousOn f (Metric.closedBall c R))
    (hhol : AnalyticOn ℂ f (Metric.ball c R)) :
    ‖Complex.iteratedDeriv n f c‖
      ≤ (n.factorial / (R ^ n)) *
          (⨆ z ∈ Metric.sphere c R, ‖f z‖) :=
by
  sorry

lemma Complex.deriv_norm_le_of_sup_circle
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (h0 : 0 < R)
    (hf : ContinuousOn f (Metric.closedBall c R))
    (hhol : AnalyticOn ℂ f (Metric.ball c R)) :
    ‖deriv f c‖
      ≤ (1 / R) * (⨆ z ∈ Metric.sphere c R, ‖f z‖) :=
by
  sorry

lemma Complex.iteratedDeriv_eq_integral_sphere
    {f : ℂ → E} {c : ℂ} {R : ℝ} (n : ℕ)
    (h0 : 0 < R)
    (hf : ContinuousOn f (Metric.closedBall c R))
    (hhol : AnalyticOn ℂ f (Metric.ball c R)) :
    Complex.iteratedDeriv n f c
      =
      ((n.factorial)⁻¹ : ℂ) •
        (1 / (2 * Real.pi * Complex.I)) •
          ∮ z in Complex.circle c R, f z / (z - c)^(n+1) :=
by
  sorry

lemma Complex.iteratedDeriv_eq_integral_sphere'
    {f : ℂ → E} {c : ℂ} {R : ℝ} (n : ℕ)
    (h0 : 0 < R)
    (hf : ContinuousOn f (Metric.closedBall c R))
    (hhol : AnalyticOn ℂ f (Metric.ball c R)) :
    Complex.iteratedDeriv n f c
      =
      ((n.factorial)⁻¹ : ℂ) •
        (1 / (2 * Real.pi * Complex.I)) •
          ∮ z in Complex.circle c R, (1 / (z - c)^(n+1)) • f z :=
by
  sorry

/-! #### Uniqueness / identity theorems style lemmas -/

lemma AnalyticOn.eq_of_eqOn_ball
    {f g : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : AnalyticOn ℂ f (Metric.ball c R))
    (hg : AnalyticOn ℂ g (Metric.ball c R))
    (hR : 0 < R)
    (hfg : ∀ᵐ z ∈ Metric.ball c R, f z = g z) :
    EqOn f g (Metric.ball c R) :=
by
  sorry

lemma AnalyticOn.eq_of_eqOn_hasLimitPoint
    {f g : ℂ → E} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) (hg : AnalyticOn ℂ g s)
    {z₀ : ℂ} (hz₀ : z₀ ∈ s) (hacc : z₀ ∈ closure s)
    (hfg : ∀ᵐ z in Measure.restrict Measure.volume s, f z = g z) :
    f = g :=
by
  sorry

lemma AnalyticOn.eq_of_eqOn_unbounded
    {f g : ℂ → E}
    (hf : AnalyticOn ℂ f Set.univ)
    (hg : AnalyticOn ℂ g Set.univ)
    (hfg : ∀ᵐ z in atTop, f z = g z) :
    f = g :=
by
  sorry

/-! #### Maximum modulus type lemmas -/

lemma Complex.norm_le_of_holomorphic_on_boundary
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (h0 : 0 < R)
    (hf : AnalyticOn ℂ f (Metric.closedBall c R))
    (hmax : ∀ z ∈ Metric.sphere c R, Complex.abs (f z) ≤ Complex.abs (f c)) :
    ∀ z ∈ Metric.closedBall c R, Complex.abs (f z) ≤ Complex.abs (f c) :=
by
  sorry

lemma Complex.norm_const_of_holomorphic_and_mod_const_on_circle
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (h0 : 0 < R)
    (hf : AnalyticOn ℂ f (Metric.closedBall c R))
    (hmod : ∀ z ∈ Metric.sphere c R, Complex.abs (f z) = Complex.abs (f c)) :
    ∀ z ∈ Metric.closedBall c R, f z = f c ∨ f z = -f c :=
by
  sorry

/-! #### Misc complex / topology interactions -/

lemma Complex.connected_preimage_ball {f : ℂ → ℂ} (hf : Continuous f) {r : ℝ} :
    IsConnected (f ⁻¹' Metric.ball (0 : ℂ) r) :=
by
  sorry

lemma Complex.preconnected_preimage_line
    {f : ℂ → ℂ} (hf : Continuous f) (a : ℂ) :
    IsPreconnected (f ⁻¹' {z | z.re = a.re}) :=
by
  sorry

lemma Complex.closed_preimage_ray
    {f : ℂ → ℂ} (hf : Continuous f) (a : ℂ) :
    IsClosed (f ⁻¹' {z | a.re ≤ z.re}) :=
by
  sorry