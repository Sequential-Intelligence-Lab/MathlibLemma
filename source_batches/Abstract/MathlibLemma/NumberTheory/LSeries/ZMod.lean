import Mathlib

/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/

lemma Complex.continuousOn_cpow {s : Set ℂ} (hs : IsOpen s)
    (h0 : ∀ z ∈ s, z ≠ 0) :
    ContinuousOn (fun z : ℂ ↦ z ^ (z : ℂ)) s := by
  sorry

lemma Complex.hasDerivAt_cpow_const {z s : ℂ} (hz : z ≠ 0) (hs : s ∉ ℤ) :
    HasDerivAt (fun w : ℂ ↦ w ^ s) (s * z ^ (s - 1)) z := by
  sorry

lemma Complex.hasDerivAt_logGamma {z : ℂ} (hz : z ∉ Set.Icc (0 : ℝ) 1) :
    HasDerivAt (fun w ↦ Complex.log (Γ w)) (Γ' z / Γ z) z := by
  sorry

lemma AnalyticOnNhd.hasDerivAt_eq_zero_of_accum_zero {f : ℂ → ℂ} {s : Set ℂ} {z₀ : ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    (hz : z₀ ∈ s)
    (hacc : (∃ᶠ z in 𝓝 z₀, f z = 0)) :
    HasDerivAt f 0 z₀ := by
  sorry

lemma AnalyticOnNhd.const_of_strictMono_re_im {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    (hs : IsPreconnected s)
    (hne : ∃ z₁ z₂ ∈ s, f z₁ ≠ f z₂)
    (hmono : ∀ᵉ z ∈ s, StrictMono (fun t : ℝ ↦ (f (z + t)).re)) :
    False := by
  sorry

lemma AnalyticOnNhd.real_range_subset_line {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    {a b : ℂ}
    (hline : ∀ z ∈ s, f z ∈ {w : ℂ | ∃ r : ℝ, w = a + r • b}) :
    ∃ φ : ℂ → ℝ, AnalyticOnNhd ℂ φ s ∧
      ∀ z ∈ s, f z = a + φ z • b := by
  sorry

lemma AnalyticOnNhd.map_eq_const_of_bddReal {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    (hs : IsPreconnected s)
    (hbdd : ∀ z ∈ s, |(f z).re| ≤ 1) :
    ∀ᵉ z ∈ s, f z = (Classical.choice (nonempty_subtype.mpr ⟨0, by simp⟩) : ℂ) := by
  sorry

/-- If two analytic functions are equal on a set with an accumulation point in a connected open set,
they are equal on the whole domain. -/
lemma AnalyticOnNhd.eq_of_eqOn_of_hasAccumulation {f g : ℂ → ℂ} {s t : Set ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    (hg : AnalyticOnNhd ℂ g s)
    (ht : IsPreconnected s)
    (hsubset : t ⊆ s)
    (htacc : ∃ z₀ ∈ s, z₀ ∈ closure t ∧ (t \ {z₀}).Nonempty)
    (heq : EqOn f g t) :
    EqOn f g s := by
  sorry

/-! ### Hurwitz zeta & related functions -/

lemma hurwitzZeta_eq_series {a s : ℂ} (ha : 0 ≤ a.re ∧ a.re < 1) (hs : 1 < s.re) :
    hurwitzZeta a s = ∑' n : ℕ, 1 / (n + a) ^ s := by
  sorry

lemma hurwitzZeta_add_int (a : ℂ) (n : ℤ) (s : ℂ) :
    hurwitzZeta (a + n) s =
      ∑ i in Finset.range n.natAbs, 1 / (a + i * (Int.sign n) : ℂ) ^ s
        + hurwitzZeta a s := by
  sorry

lemma hurwitzZeta_periodic_int (a : ℂ) (s : ℂ) :
    Function.Periodic (fun z : ℂ ↦ hurwitzZeta (z + a) s) 1 := by
  sorry

lemma hurwitzZeta_reflection_special (a : ℂ) (n : ℕ) :
    hurwitzZeta a (1 - (2 * n : ℕ)) =
      (-1) ^ n * (2 * π) ^ (2 * n) /
        ((2 * (2 * n)!) : ℂ) *
        (∑ k : ℕ in Finset.range (2 * n), Bernoulli k * a ^ (2 * n - k)) := by
  sorry

lemma hurwitzZeta_real_symm {x s : ℝ} (hx : 0 < x) (hs : 1 < s) :
    hurwitzZeta (x : ℂ) (s : ℂ) = hurwitzZeta ((1 - x) : ℂ) (s : ℂ) := by
  sorry

lemma hurwitzZeta_conj (a s : ℂ) :
    hurwitzZeta (conj a) (conj s) = conj (hurwitzZeta a s) := by
  sorry

lemma completedHurwitzZetaEven_real_nonneg {x s : ℝ}
    (hx : 0 < x) (hs : 1 ≤ s) :
    0 ≤ (completedHurwitzZetaEven (x : AddCircle 1) (s : ℂ)).re := by
  sorry

lemma completedHurwitzZetaOdd_real_nonpos {x s : ℝ}
    (hx : 0 < x) (hs : 1 ≤ s) :
    (completedHurwitzZetaOdd (x : AddCircle 1) (s : ℂ)).re ≤ 0 := by
  sorry

lemma completedHurwitzZetaEven_eq_zero_of_half_int (a : AddCircle 1) (k : ℤ) :
    completedHurwitzZetaEven a (k + (1 / 2 : ℂ)) = 0 := by
  sorry

lemma hurwitzZeta_strictMono_re_on_real_line {a : ℝ} (ha : 0 < a) :
    StrictMono fun s : ℝ ↦ (hurwitzZeta (a : ℂ) (s : ℂ)).re := by
  sorry

lemma hurwitzZeta_tendsto_atTop_real {a : ℝ} (ha : 0 < a) :
    Tendsto (fun s : ℝ ↦ hurwitzZeta (a : ℂ) (s : ℂ)) atTop (𝓝 1) := by
  sorry

/-! ### Dirichlet / L-series style lemmas -/

lemma LSeriesSummable_of_nonneg_real {f : ℕ → ℝ} {s : ℝ}
    (hf : ∀ n, 0 ≤ f n)
    (hs : 1 < s)
    (hdec : ∀ᶠ n in atTop, f (n+1) ≤ f n)
    (hzero : Tendsto f atTop (𝓝 0)) :
    LSeriesSummable (fun n ↦ (f n : ℂ)) (s : ℂ) := by
  sorry

lemma LSeries_eq_mellin {f : ℝ → ℝ} (s : ℂ)
    (hpos : ∀ x > 0, 0 ≤ f x)
    (hdec : ∀ x y, 0 < x → x ≤ y → f y ≤ f x)
    (h_int : IntegrableOn (fun x ↦ (x : ℂ) ^ (-s) * f x) (Set.Ioi 0) volume)
    (hsum : ∀ n : ℕ, f (n+1) = ∫ x in (n : ℝ)..(n+1), f x) :
    LSeries (fun n ↦ f (n+1) : ℕ → ℂ) s =
      ∫ x in (1 : ℝ)..∞, (x : ℂ) ^ (-s) * f x := by
  sorry

lemma LSeriesSummable_of_geometric_bound {f : ℕ → ℂ} {s : ℂ}
    (A r : ℝ) (hr : 0 < r) (hA : 0 < A)
    (hf : ∀ n, ‖f n‖ ≤ A * r ^ n)
    (hs : 1 < s.re)
    (hrr : r < 1) :
    LSeriesSummable f s := by
  sorry

lemma LSeries_eq_tsum_mul_zeta {a : ℕ → ℂ} {s : ℂ}
    (hs : 1 < s.re)
    (ha : Summable a)
    (hp : ∀ n, 0 < n → ∑' d : ℕ, a d * (if d ∣ n then 1 else 0) = a n) :
    LSeries (fun n ↦ a n) s =
      (∑' n : ℕ, a n / (n : ℂ) ^ s) * riemannZeta s := by
  sorry

lemma LFunction_bounded_on_vertical_strip {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (σ₁ σ₂ T : ℝ) (hσ : σ₁ ≤ σ₂) :
    ∃ C : ℝ, 0 < C ∧
      ∀ z : ℂ, σ₁ ≤ z.re → z.re ≤ σ₂ → ‖z.im‖ ≤ T → ‖ZMod.LFunction Φ z‖ ≤ C := by
  sorry

lemma LFunction_growth_vertical_line {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (σ : ℝ) :
    ∃ A B : ℝ, 0 < A ∧ 0 ≤ B ∧
      ∀ t : ℝ, ‖ZMod.LFunction Φ (σ + t * Complex.I)‖ ≤ A * (‖t‖ + 1) ^ B := by
  sorry

/-! ### ZMod / Fourier / additive characters -/

lemma ZMod.stdAddChar_isUnit (N : ℕ) [NeZero N] :
    IsUnit (ZMod.stdAddChar (N := N)) := by
  sorry

lemma ZMod.stdAddChar_primitive_iff_coprime (N : ℕ) [NeZero N] :
    IsPrimitive (ZMod.stdAddChar (N := N)) ↔ True := by
  sorry

lemma ZMod.dft_involution_scaled {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) :
    ZMod.𝓕 (ZMod.𝓕 Φ) = fun x ↦ N • Φ (-x) := by
  sorry

lemma ZMod.dft_isometry_L2 {N : ℕ} [NeZero N] :
    Isometry
      (fun Φ : ZMod N → ℂ ↦ (N : ℝ)⁻¹ / 2 • ZMod.𝓕 Φ) := by
  sorry

lemma ZMod.dft_convolution {N : ℕ} [NeZero N]
    (f g : ZMod N → ℂ) :
    ZMod.𝓕 (fun x ↦ ∑ y, f y * g (x - y)) =
      fun x ↦ ZMod.𝓕 f x * ZMod.𝓕 g x := by
  sorry

lemma ZMod.dft_translate {N : ℕ} [NeZero N]
    (f : ZMod N → ℂ) (a : ZMod N) :
    ZMod.𝓕 (fun x ↦ f (x + a)) =
      fun j ↦ ZMod.stdAddChar (a * j) * ZMod.𝓕 f j := by
  sorry

lemma ZMod.dft_negate {N : ℕ} [NeZero N]
    (f : ZMod N → ℂ) :
    ZMod.𝓕 (fun x ↦ f (-x)) = fun j ↦ ZMod.𝓕 f (-j) := by
  sorry

lemma ZMod.LFunction_translate_argument {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (a : ZMod N) (s : ℂ) :
    ZMod.LFunction (fun x ↦ Φ (x + a)) s =
      ZMod.LFunction Φ s * ZMod.LFunction (fun x ↦ ZMod.stdAddChar (a * x)) s := by
  sorry

lemma ZMod.LFunction_mul_character {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (χ : ZMod N →* ℂ) (s : ℂ) :
    ZMod.LFunction (fun x ↦ χ x * Φ x) s =
      ∑ j : ZMod N, χ j * ZMod.LFunction (fun x ↦ Φ (x + j)) s := by
  sorry

lemma ZMod.LFunction_additive_twist {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (a : ℤ) (s : ℂ) :
    ZMod.LFunction (fun x ↦ Φ x * Complex.exp (2 * π * Complex.I * a * x.val / N)) s =
      ∑ j : ZMod N, ZMod.𝓕 Φ j *
        expZeta (ZMod.toAddCircle (j + a)) s := by
  sorry

/-! ### Completed L-function: zeros, growth, symmetry -/

lemma ZMod.completedLFunction_real_on_real_even {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (hΦ : Φ.Even) :
    ∀ s : ℝ, (ZMod.completedLFunction Φ s).im = 0 := by
  sorry

lemma ZMod.completedLFunction_conj {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ) :
    ZMod.completedLFunction (fun x ↦ Complex.conj (Φ x)) (Complex.conj s) =
      Complex.conj (ZMod.completedLFunction Φ s) := by
  sorry

lemma ZMod.completedLFunction_growth_on_vertical_line {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (σ : ℝ) :
    ∃ A B : ℝ, 0 < A ∧ 0 ≤ B ∧
      ∀ t : ℝ, ‖ZMod.completedLFunction Φ (σ + t * Complex.I)‖ ≤ A * (‖t‖ + 1) ^ B := by
  sorry

lemma ZMod.completedLFunction_functional_equation_pair {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (hΦe : Φ.Even) (hΦo : Φ.Odd) (s : ℂ) :
    ZMod.completedLFunction (fun x ↦ Φ x + Φ (-x)) (1 - s) =
      N ^ (s - 1) * ZMod.completedLFunction (ZMod.𝓕 Φ) s := by
  sorry

lemma ZMod.completedLFunction_hasSymmetricZeros {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (hΦ : Φ.Even)
    {ρ : ℂ} (hρ : ZMod.completedLFunction Φ ρ = 0) :
    ZMod.completedLFunction Φ (1 - ρ) = 0 := by
  sorry

lemma ZMod.completedLFunction_critical_strip_bounded {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (T : ℝ) :
    ∃ C : ℝ, 0 < C ∧
      ∀ s : ℂ, 0 ≤ s.re → s.re ≤ 1 → ‖s.im‖ ≤ T →
        ‖ZMod.completedLFunction Φ s‖ ≤ C := by
  sorry

lemma ZMod.completedLFunction_symmetry_real_axis {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ) :
    ZMod.completedLFunction Φ s =
      Complex.conj (ZMod.completedLFunction Φ (Complex.conj s)) := by
  sorry

/-! ### Even / Odd functions on `ZMod` and interactions -/

lemma ZMod.Even.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Even) (hg : g.Even) :
    (fun x ↦ f x * g x).Even := by
  sorry

lemma ZMod.Odd.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Odd) (hg : g.Odd) :
    (fun x ↦ f x * g x).Even := by
  sorry

lemma ZMod.Odd.add {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Odd) (hg : g.Odd) :
    (fun x ↦ f x + g x).Odd := by
  sorry

lemma ZMod.Even.comp_zModHom {N M : ℕ} [NeZero N] [NeZero M]
    {f : ZMod M → ℂ} (hf : f.Even)
    (φ : ZMod N →+ ZMod M) :
    (fun x ↦ f (φ x)).Even := by
  sorry

lemma ZMod.Odd.comp_zModHom {N M : ℕ} [NeZero N] [NeZero M]
    {f : ZMod M → ℂ} (hf : f.Odd)
    (φ : ZMod N →+ ZMod M) :
    (fun x ↦ f (φ x)).Odd := by
  sorry

lemma ZMod.Even.sum_eq_two_sum_half {N : ℕ} [NeZero N]
    {f : ZMod N → ℂ} (hf : f.Even) (hodd : N % 2 = 1) :
    ∑ x : ZMod N, f x =
      2 * ∑ x : ZMod N, f x * (if x.val < N / 2 then 1 else 0) := by
  sorry

/-! ### Zeta and L-function special value style lemmas -/

lemma riemannZeta_at_even_nat (k : ℕ) :
    riemannZeta (2 * (k+1)) =
      ((-1) ^ (k+1) * (2 * π) ^ (2 * (k+1)) /
        ((2 * (2 * (k+1))!) : ℂ)) *
        (Bernoulli (2 * (k+1))) := by
  sorry

lemma riemannZeta_deriv_at_0 :
    deriv riemannZeta 0 =
      -Complex.log (2 * π) / 2 := by
  sorry

lemma riemannZeta_tendsto_one_from_right :
    Tendsto riemannZeta (𝓝[>] 1) atTop := by
  sorry

lemma riemannZeta_nonzero_on_re_gt_1 :
    ∀ z : ℂ, 1 < z.re → riemannZeta z ≠ 0 := by
  sorry

lemma LFunction_residue_at_one_unique {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (c : ℂ)
    (hres : Tendsto (fun s ↦ (s - 1) * ZMod.LFunction Φ s) (𝓝[≠] 1) (𝓝 c)) :
    c = ∑ j, Φ j / N := by
  sorry

lemma ZMod.LFunction_nonzero_real_gt_1 {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℝ) (hs : 1 < s) (hpos : ∀ n, 0 ≤ (Φ n).re)
    (hpos0 : ∃ n, 0 < (Φ n).re) :
    ZMod.LFunction Φ s ≠ 0 := by
  sorry

/-! ### Miscellaneous analytic number theory style lemmas -/

lemma expZeta_conj (a s : ℂ) :
    expZeta (Complex.conj a) (Complex.conj s) =
      Complex.conj (expZeta a s) := by
  sorry

lemma expZeta_periodic_one (a s : ℂ) :
    expZeta (a + 1) s = expZeta a s := by
  sorry

lemma expZeta_shift_integer (a : ℂ) (k : ℤ) (s : ℂ) :
    expZeta (a + k) s =
      expZeta a s +
        ∑ i in Finset.range k.natAbs,
          (Complex.exp (2 * π * Complex.I * (a + i * Int.sign k)) / (a + i * Int.sign k) ^ s) := by
  sorry

lemma cosZeta_even_in_a (a s : ℂ) :
    cosZeta (-a) s = cosZeta a s := by
  sorry

lemma sinZeta_odd_in_a (a s : ℂ) :
    sinZeta (-a) s = - sinZeta a s := by
  sorry

lemma completedCosZeta_even_in_a (a s : ℂ) :
    completedCosZeta (-a) s = completedCosZeta a s := by
  sorry

lemma completedSinZeta_odd_in_a (a s : ℂ) :
    completedSinZeta (-a) s = - completedSinZeta a s := by
  sorry

lemma completedCosZeta_conj (a s : ℂ) :
    completedCosZeta (Complex.conj a) (Complex.conj s) =
      Complex.conj (completedCosZeta a s) := by
  sorry

lemma completedSinZeta_conj (a s : ℂ) :
    completedSinZeta (Complex.conj a) (Complex.conj s) =
      Complex.conj (completedSinZeta a s) := by
  sorry

/-! ### Connectedness / preconnectedness tricks -/

lemma isPreconnected_of_isConnected_compl_countable
    {s : Set ℂ} (hs : (sᶜ).Countable) :
    IsPreconnected s := by
  sorry

lemma isPreconnected_Icc_complex (a b : ℂ) :
    IsPreconnected (Set.Icc a b) := by
  sorry

lemma isPreconnected_halfPlane_re_ge (σ : ℝ) :
    IsPreconnected {z : ℂ | σ ≤ z.re} := by
  sorry

lemma isPreconnected_strip (σ₁ σ₂ : ℝ) :
    IsPreconnected {z : ℂ | σ₁ ≤ z.re ∧ z.re ≤ σ₂} := by
  sorry

/-! ### Misc complex-analytic inequalities / bounds -/

lemma Complex.cpow_bound_of_re_pos {z w : ℂ}
    (hz : 0 < z.re) (hw : 0 ≤ w.re) :
    ‖z ^ w‖ ≤ ‖z‖ ^ w.re := by
  sorry

lemma Complex.gamma_stirling_bound {z : ℂ}
    (hz : 1 ≤ z.re) :
    ‖Γ z‖ ≤ (2 * π) ^ (1/2 : ℝ) * ‖z‖ ^ (z.re - 1/2) * Real.exp (-z.re) := by
  sorry

lemma Complex.zeta_convexity_bound {s : ℂ} (hs : 0 ≤ s.re ∧ s.re ≤ 1) :
    ‖riemannZeta s‖ ≤
      (‖s‖ + 2) ^ (1 - s.re) := by
  sorry

lemma ZMod.LFunction_convexity_bound {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ)
    (hs : 0 ≤ s.re ∧ s.re ≤ 1) :
    ‖ZMod.LFunction Φ s‖ ≤
      (N : ℝ) ^ (1/2) * (‖s‖ + 2) ^ (1 - s.re) := by
  sorry

/-! ### Integration / Mellin transform and L-functions -/

lemma mellin_eq_Laplace_log {f : ℝ → ℝ} {s : ℂ}
    (hpos : ∀ x > 0, 0 ≤ f x)
    (hcont : ContinuousOn f (Set.Ioi 0))
    (hdec : ∀ x ≥ 1, f (2 * x) ≤ f x)
    (hint : IntegrableOn (fun x ↦ (x : ℂ) ^ (s - 1) * f x) (Set.Ioi 0) volume) :
    ∫ x in (0 : ℝ)..∞, (x : ℂ) ^ (s - 1) * f x =
      ∫ x in (0 : ℝ)..∞, Complex.exp (-s * Complex.log x) * f x := by
  sorry

lemma LFunction_as_Mellin_theta {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ) :
    ZMod.LFunction Φ s =
      (1 / Γ s) *
      ∫ x in (0 : ℝ)..∞, x ^ (s - 1) *
        (∑ j : ZMod N, Φ j * Complex.exp (-π * (x * j.val / N) ^ 2)) := by
  sorry

/-! ### Probability-style lemma using characters on ZMod -/

lemma ZMod.stdAddChar_expectation_zero
    {N : ℕ} [NeZero N] {ω : Type*} [Fintype ω]
    (X : ω → ZMod N)
    (hX : ∀ a : ZMod N, (Fintype.card {ω' : ω // X ω' = a}) = Fintype.card ω / N) :
    (∑ ω, ZMod.stdAddChar (X ω)) = 0 := by
  sorry

/-! ### Discrete harmonic analysis lemma -/

lemma ZMod.dft_plancherel {N : ℕ} [NeZero N]
    (f g : ZMod N → ℂ) :
    ∑ x, f x * Complex.conj (g x) =
      (1 / N : ℂ) * ∑ j, ZMod.𝓕 f j * Complex.conj (ZMod.𝓕 g j) := by
  sorry