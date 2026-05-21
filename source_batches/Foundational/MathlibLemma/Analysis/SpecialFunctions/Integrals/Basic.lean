import Mathlib

lemma integral_id_sq (a b : ℝ) :
    ∫ x in a..b, x^2 = (b^3 - a^3) / 3 := by
  sorry

lemma integral_id_cube (a b : ℝ) :
    ∫ x in a..b, x^3 = (b^4 - a^4) / 4 := by
  sorry

lemma integral_affine_id (a b c d : ℝ) :
    ∫ x in a..b, (c * x + d) = c * (b^2 - a^2) / 2 + d * (b - a) := by
  sorry

lemma integral_const_add_id (a b c : ℝ) :
    ∫ x in a..b, (x + c) = (b^2 - a^2) / 2 + c * (b - a) := by
  sorry

lemma intervalIntegrable_abs (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => |x|) volume a b := by
  sorry

lemma integral_abs_symm (a : ℝ) :
    ∫ x in -a..a, |x| = a^2 := by
  sorry

lemma integral_even_function (a : ℝ) (f : ℝ → ℝ)
    (hf : ∀ x, f (-x) = f x)
    (hint : IntervalIntegrable f volume (-a) a) :
    ∫ x in -a..a, f x = 2 * ∫ x in 0..a, f x := by
  sorry

lemma integral_odd_function (a : ℝ) (f : ℝ → ℝ)
    (hf : ∀ x, f (-x) = - f x)
    (hint : IntervalIntegrable f volume (-a) a) :
    ∫ x in -a..a, f x = 0 := by
  sorry

lemma intervalIntegrable_pow_abs (a b : ℝ) (n : ℕ) :
    IntervalIntegrable (fun x : ℝ => |x|^n) volume a b := by
  sorry

lemma integral_pow_abs (a b : ℝ) (n : ℕ) :
    (∫ x in a..b, |x|^n) =
      (∫ x in min a b..max a b, |x|^n) := by
  sorry

lemma integral_inv_sq (a b : ℝ) (h : (0 : ℝ) ∉ [[a,b]]) :
    ∫ x in a..b, x⁻¹ ^ 2 = (a⁻¹ - b⁻¹) := by
  sorry

lemma integral_inv_pow (a b : ℝ) (n : ℕ) (hn : 1 < n) (h0 : (0 : ℝ) ∉ [[a,b]]) :
    ∫ x in a..b, x^(- (n : ℤ)) =
      (a^(1 - n) - b^(1 - n)) / (n - 1) := by
  sorry

lemma integral_one_div_sq (a b : ℝ) (h : (0 : ℝ) ∉ [[a,b]]) :
    ∫ x in a..b, 1 / x^2 = a⁻¹ - b⁻¹ := by
  sorry

lemma integral_log_abs (a b : ℝ) (h : (0 : ℝ) ∉ [[a,b]]) :
    ∫ x in a..b, Real.log |x| = b * Real.log |b| - a * Real.log |a| - (b - a) := by
  sorry

lemma integral_log_abs_of_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫ x in a..b, Real.log x = b * Real.log b - a * Real.log a - (b - a) := by
  sorry

lemma integral_log_abs_of_neg {a b : ℝ} (ha : a < 0) (hb : b < 0) :
    ∫ x in a..b, Real.log (-x) =
      (-b) * Real.log (-b) - (-a) * Real.log (-a) - (b - a) := by
  sorry

lemma integral_const_mul_log (a b c : ℝ) :
    ∫ x in a..b, c * Real.log x = c * (b * Real.log b - a * Real.log a - (b - a)) := by
  sorry

lemma intervalIntegrable_log_abs (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.log |x|) volume a b := by
  sorry

lemma integral_exp_mul (a b c : ℝ) :
    ∫ x in a..b, Real.exp (c * x) = (Real.exp (c * b) - Real.exp (c * a)) / c := by
  sorry

lemma integral_exp_neg_sq (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.exp (-x^2)) volume a b := by
  sorry

lemma integral_gaussian_one_side :
    ∫ x in 0..(Real.sqrt π / 2), Real.exp (-x^2) = (Real.sqrt π) / 2 := by
  sorry

lemma integral_cos_mul (a b c : ℝ) :
    ∫ x in a..b, Real.cos (c * x) = (Real.sin (c * b) - Real.sin (c * a)) / c := by
  sorry

lemma integral_sin_mul (a b c : ℝ) :
    ∫ x in a..b, Real.sin (c * x) = (Real.cos (c * a) - Real.cos (c * b)) / c := by
  sorry

lemma integral_sin_sq_on_0_pi :
    ∫ x in 0..Real.pi, Real.sin x ^ 2 = Real.pi / 2 := by
  sorry

lemma integral_cos_sq_on_0_pi :
    ∫ x in 0..Real.pi, Real.cos x ^ 2 = Real.pi / 2 := by
  sorry

lemma integral_sin_cos (a b : ℝ) :
    ∫ x in a..b, Real.sin x * Real.cos x = (Real.sin x ^ 2 / 2) |a..b := by
  sorry

lemma integral_cos_sin (a b : ℝ) :
    ∫ x in a..b, Real.cos x * Real.sin x = (Real.sin x ^ 2 / 2) |a..b := by
  sorry

lemma integral_sin_add (a b c : ℝ) :
    ∫ x in a..b, Real.sin (x + c) = Real.cos (a + c) - Real.cos (b + c) := by
  sorry

lemma integral_cos_add (a b c : ℝ) :
    ∫ x in a..b, Real.cos (x + c) = Real.sin (b + c) - Real.sin (a + c) := by
  sorry

lemma integral_sin_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.sin (x + Real.pi) = - ∫ x in a..b, Real.sin x := by
  sorry

lemma integral_cos_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.cos (x + Real.pi) = - ∫ x in a..b, Real.cos x := by
  sorry

lemma integral_cos_sq_add_sin_sq (a b : ℝ) :
    ∫ x in a..b, (Real.cos x ^ 2 + Real.sin x ^ 2) = b - a := by
  sorry

lemma integral_sin_mul_cos_on_0_pi :
    ∫ x in 0..Real.pi, Real.sin x * Real.cos x = 0 := by
  sorry

lemma integral_sin_pow_on_0_pi_pos (n : ℕ) :
    0 < ∫ x in 0..Real.pi, Real.sin x ^ (n + 1) := by
  sorry

lemma integral_cos_pow_on_0_pi_nonneg (n : ℕ) :
    0 ≤ ∫ x in 0..Real.pi, Real.cos x ^ (2 * n) := by
  sorry

lemma integral_cos_pow_on_0_pi (n : ℕ) :
    ∫ x in 0..Real.pi, Real.cos x ^ (2 * n + 1) = 0 := by
  sorry

lemma integral_sin_two_mul (a b : ℝ) :
    ∫ x in a..b, Real.sin (2 * x) = Real.cos (2 * a) - Real.cos (2 * b) := by
  sorry

lemma integral_cos_two_mul (a b : ℝ) :
    ∫ x in a..b, Real.cos (2 * x) = (Real.sin (2 * b) - Real.sin (2 * a)) := by
  sorry

lemma integral_sinc (a b : ℝ) :
    IntervalIntegrable Real.sinc volume a b := by
  sorry

lemma integral_sinc_sq (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.sinc x ^ 2) volume a b := by
  sorry

lemma integral_const_mul (a b c : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, c * f x = c * ∫ x in a..b, f x := by
  sorry

lemma integral_mul_const (a b c : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, f x * c = (∫ x in a..b, f x) * c := by
  sorry

lemma integral_add (a b : ℝ) (f g : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) :
    ∫ x in a..b, f x + g x = ∫ x in a..b, f x + ∫ x in a..b, g x := by
  sorry

lemma integral_sub (a b : ℝ) (f g : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) :
    ∫ x in a..b, f x - g x = ∫ x in a..b, f x - ∫ x in a..b, g x := by
  sorry

lemma integral_neg (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, - f x = - ∫ x in a..b, f x := by
  sorry

lemma integral_id_pow (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, x^n =
      (b^(n + 1) - a^(n + 1)) / (n + 1) := by
  sorry

lemma integral_comp_affine (a b c d : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume (c * a + d) (c * b + d)) :
    ∫ x in a..b, f (c * x + d) = (1 / c) * ∫ u in c * a + d..c * b + d, f u := by
  sorry

lemma integral_comp_affine_neg (a b c d : ℝ) (hc : c ≠ 0) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume (c * a + d) (c * b + d)) :
    ∫ x in b..a, f (c * x + d) = (1 / c) * ∫ u in c * b + d..c * a + d, f u := by
  sorry

lemma integral_id_abs (a b : ℝ) :
    ∫ x in a..b, |x| = ∫ x in min a b..max a b, |x| := by
  sorry

lemma integral_indicator_Icc (a b c d : ℝ) :
    ∫ x in a..b, (Set.indicator (Set.Icc c d) (fun _ => (1 : ℝ)) x) =
      (max (min b d) c - max (min a d) c) := by
  sorry

lemma integral_indicator_Ioc (a b c d : ℝ) :
    ∫ x in a..b, (Set.indicator (Set.Ioc c d) (fun _ => (1 : ℝ)) x) =
      (max (min b d) c - max (min a d) c) := by
  sorry

lemma integral_indicator_Ioo (a b c d : ℝ) :
    ∫ x in a..b, (Set.indicator (Set.Ioo c d) (fun _ => (1 : ℝ)) x) =
      max (min b d) c - max (min a d) c := by
  sorry

lemma integral_piecewise_two (a b c : ℝ) :
    ∫ x in a..b, (if x ≤ c then (1 : ℝ) else 0) =
      max (min b c) a - a := by
  sorry

lemma intervalIntegrable_max (a b : ℝ) (f g : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) :
    IntervalIntegrable (fun x => max (f x) (g x)) volume a b := by
  sorry

lemma intervalIntegrable_min (a b : ℝ) (f g : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) :
    IntervalIntegrable (fun x => min (f x) (g x)) volume a b := by
  sorry

lemma integral_max_le (a b : ℝ) (f g : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b)
    (hfg : ∀ x ∈ Set.Icc a b, f x ≤ g x) :
    ∫ x in a..b, f x ≤ ∫ x in a..b, g x := by
  sorry

lemma integral_nonneg_of_nonneg (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hnonneg : ∀ x ∈ Set.Icc a b, 0 ≤ f x) :
    0 ≤ ∫ x in a..b, f x := by
  sorry

lemma integral_nonpos_of_nonpos (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hnonpos : ∀ x ∈ Set.Icc a b, f x ≤ 0) :
    ∫ x in a..b, f x ≤ 0 := by
  sorry

lemma integral_abs_le_integral_abs (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    |∫ x in a..b, f x| ≤ ∫ x in a..b, |f x| := by
  sorry

lemma integral_substitution_mul (a b : ℝ) (f : ℝ → ℝ) (g : ℝ → ℝ)
    (hderiv : ∀ x ∈ Set.Icc a b, HasDerivAt g (f x) x)
    (hg : ContinuousOn g (Set.Icc a b))
    (hint : IntervalIntegrable (fun x => f x * (g x)) volume a b) :
    ∫ x in a..b, f x * g x =
      (g b)^2 / 2 - (g a)^2 / 2 := by
  sorry

lemma integral_sin_sq_mul (a b c : ℝ) :
    ∫ x in a..b, Real.sin (c * x) ^ 2 =
      (b - a) / 2 - (Real.sin (2 * c * b) - Real.sin (2 * c * a)) / (4 * c) := by
  sorry

lemma integral_cos_sq_mul (a b c : ℝ) :
    ∫ x in a..b, Real.cos (c * x) ^ 2 =
      (b - a) / 2 + (Real.sin (2 * c * b) - Real.sin (2 * c * a)) / (4 * c) := by
  sorry

lemma integral_sin_div_x_sq (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.sin x / x^2) volume a b := by
  sorry

lemma integral_sin_over_x (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.sin x / x) volume a b := by
  sorry

lemma integral_sin_over_x_symm (a : ℝ) :
    ∫ x in -a..a, Real.sin x / x = 2 * ∫ x in 0..a, Real.sinc x := by
  sorry

lemma integral_cos_over_x (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.cos x / x) volume a b := by
  sorry

lemma integral_pow_comp (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, (x^n)^2 = (b^(2*n + 1) - a^(2*n + 1)) / (2*n + 1) := by
  sorry

lemma integral_inv_one_add_sq_shift (a b c : ℝ) :
    ∫ x in a..b, 1 / (1 + (x - c)^2) = Real.arctan (b - c) - Real.arctan (a - c) := by
  sorry

lemma integral_one_div_one_add_sq_shift (a b c : ℝ) :
    ∫ x in a..b, (1 : ℝ) / (1 + (x + c)^2) =
      Real.arctan (b + c) - Real.arctan (a + c) := by
  sorry

lemma integral_inv_one_add_sq_mul (a b c : ℝ) :
    ∫ x in a..b, 1 / (1 + (c * x)^2) =
      (Real.arctan (c * b) - Real.arctan (c * a)) / c := by
  sorry

lemma integral_arctan (a b : ℝ) :
    ∫ x in a..b, Real.arctan x = b * Real.arctan b - a * Real.arctan a -
      (1 / 2) * (Real.log (1 + b^2) - Real.log (1 + a^2)) := by
  sorry

lemma integral_tan (a b : ℝ) (h : ∀ x ∈ Set.Icc a b, Real.cos x ≠ 0) :
    ∫ x in a..b, Real.tan x = -Real.log |Real.cos b| + Real.log |Real.cos a| := by
  sorry

lemma integral_cot (a b : ℝ) (h : ∀ x ∈ Set.Icc a b, Real.sin x ≠ 0) :
    ∫ x in a..b, Real.cot x = Real.log |Real.sin b| - Real.log |Real.sin a| := by
  sorry

lemma integral_pow_mul_exp (a b : ℝ) (n : ℕ) :
    IntervalIntegrable (fun x : ℝ => x^n * Real.exp x) volume a b := by
  sorry

lemma integral_exp_neg_mul_sq (a b c : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.exp (-c * x^2)) volume a b := by
  sorry

lemma integral_cos_mul_sin (a b : ℝ) :
    ∫ x in a..b, Real.cos x * Real.sin x = (Real.sin x^2 / 2) |a..b := by
  sorry

lemma integral_pow_real_norm (a b : ℝ) (n : ℕ) :
    IntervalIntegrable (fun x : ℝ => ‖x‖^n) volume a b := by
  sorry

lemma integral_norm_le_of_le (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hbound : ∀ x ∈ Set.Icc a b, ‖f x‖ ≤ 1) :
    ‖∫ x in a..b, f x‖ ≤ |b - a| := by
  sorry

lemma integral_comp_sin (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable (fun x => f (Real.sin x)) volume a b) :
    IntervalIntegrable f volume (-1) 1 := by
  sorry

lemma integral_comp_cos (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable (fun x => f (Real.cos x)) volume a b) :
    IntervalIntegrable f volume (-1) 1 := by
  sorry

lemma integral_pow_on_unit_interval (n : ℕ) :
    ∫ x in (0 : ℝ)..1, x^n = 1 / (n + 1) := by
  sorry

lemma integral_pow_on_unit_interval_shift (n : ℕ) :
    ∫ x in (0 : ℝ)..1, (1 - x)^n = 1 / (n + 1) := by
  sorry

lemma integral_polynomial (a b : ℝ) (p : Polynomial ℝ) :
    ∫ x in a..b, p.eval x =
      (p.antiderivative.eval b - p.antiderivative.eval a) := by
  sorry

lemma integral_rational_function_quadratic (a b : ℝ) :
    IntervalIntegrable (fun x : ℝ => 1 / (x^2 + 1)) volume a b := by
  sorry

lemma integral_log_one_plus (a b : ℝ) (h : ∀ x ∈ Set.Icc a b, -1 < x) :
    ∫ x in a..b, Real.log (1 + x) =
      (1 + b) * Real.log (1 + b) - (1 + a) * Real.log (1 + a) - (b - a) := by
  sorry

lemma integral_exp_comp (a b : ℝ) (f : ℝ → ℝ)
    (hderiv : ∀ x ∈ Set.Icc a b, HasDerivAt f (Real.exp x) x)
    (hf : ContinuousOn f (Set.Icc a b)) :
    ∫ x in a..b, Real.exp x = f b - f a := by
  sorry
