import Mathlib

lemma intervalIntegrable_pow_of_nonneg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) (h : a ≤ b) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry

lemma intervalIntegrable_pow_of_nonpos {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) (h : b ≤ a) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry

lemma intervalIntegrable_pow_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) :
    IntervalIntegrable (fun x : ℝ => |x| ^ n) μ a b := by
  sorry

lemma intervalIntegrable_zpow_of_nonneg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {n : ℤ} (hpos : 0 ≤ n) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry

lemma intervalIntegrable_zpow_of_neg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {n : ℤ} (hneg : n < 0) (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry

lemma intervalIntegrable_rpow_nonneg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x => x ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_neg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : r < 0) (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => |x| ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_mul_self {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => (x * x) ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => (x ^ 2) ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_add {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r s : ℝ} (h : 0 ≤ r + s ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ (r + s)) μ a b := by
  sorry

lemma intervalIntegrable_rpow_sub {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r s : ℝ} (h : 0 ≤ r - s ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ (r - s)) μ a b := by
  sorry

lemma intervalIntegrable_const_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r c : ℝ} (h : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => c * x ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_const_mul {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r c : ℝ} (h : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r * c) μ a b := by
  sorry

lemma intervalIntegrable_rpow_mul {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r s : ℝ} (hr : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]])
    (hs : 0 ≤ s ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r * x ^ s) μ a b := by
  sorry

lemma intervalIntegrable_rpow_div {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r s : ℝ} (hr : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]])
    (hs : 0 ≤ s ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r / x ^ s) μ a b := by
  sorry

lemma intervalIntegrable_rpow_neg_one {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ (-1 : ℝ)) μ a b := by
  sorry

lemma intervalIntegrable_inv_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x⁻¹ * x ^ r) μ a b := by
  sorry

lemma intervalIntegrable_rpow_inv {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : r ≠ 0) (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (x ^ r)⁻¹) μ a b := by
  sorry

lemma intervalIntegrable_abs_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (h : -1 < r) :
    IntervalIntegrable (fun x => |x| ^ r) volume a b := by
  sorry

lemma integrableOn_Ioc_rpow_iff {s t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x => x ^ s) (Ioc (0 : ℝ) t) ↔ -1 < s := by
  sorry

lemma integrableOn_Icc_rpow_iff {s t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x => x ^ s) (Icc (0 : ℝ) t) ↔ -1 < s := by
  sorry

lemma integrableOn_Ioi_rpow_iff {s : ℝ} :
    IntegrableOn (fun x : ℝ => x ^ s) (Ioi 0) ↔ 1 < s := by
  sorry

lemma integrableOn_Ioi_rpow_iff' {s : ℝ} :
    IntegrableOn (fun x : ℝ => x ^ s) (Ioi 1) ↔ s < -1 := by
  sorry

lemma integrableOn_Ioi_rpow_mul_exp_neg_sq
    {s : ℝ} :
    IntegrableOn (fun x : ℝ => x ^ s * Real.exp (-x^2)) (Ioi 0) := by
  sorry

lemma intervalIntegrable_exp_neg_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (-x^2)) μ a b := by
  sorry

lemma intervalIntegrable_exp_neg_mul_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} (hc : 0 < c) :
    IntervalIntegrable (fun x : ℝ => Real.exp (-c * x^2)) μ a b := by
  sorry

lemma intervalIntegrable_exp_neg_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (-|x|)) μ a b := by
  sorry

lemma intervalIntegrable_const_mul_exp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => c * Real.exp x) μ a b := by
  sorry

lemma intervalIntegrable_exp_add_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (x + c)) μ a b := by
  sorry

lemma intervalIntegrable_exp_sub_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (x - c)) μ a b := by
  sorry

lemma intervalIntegrable_exp_mul_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (c * x)) μ a b := by
  sorry

lemma intervalIntegrable_const_add_exp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => c + Real.exp x) μ a b := by
  sorry

lemma intervalIntegrable_log_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log |x|) μ a b := by
  sorry

lemma intervalIntegrable_log_one_add {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (-1 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log (1 + x)) μ a b := by
  sorry

lemma intervalIntegrable_log_abs_one_add {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (-1 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log |1 + x|) μ a b := by
  sorry

lemma intervalIntegrable_log_comp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f [[a, b]]) (h0 : ∀ x ∈ [[a, b]], 0 < f x) :
    IntervalIntegrable (fun x => Real.log (f x)) μ a b := by
  sorry

lemma intervalIntegrable_log_abs_comp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f [[a, b]]) (h0 : ∀ x ∈ [[a, b]], f x ≠ 0) :
    IntervalIntegrable (fun x => Real.log |f x|) μ a b := by
  sorry

lemma intervalIntegrable_inv_comp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f [[a, b]]) (h0 : ∀ x ∈ [[a, b]], f x ≠ 0) :
    IntervalIntegrable (fun x => (f x)⁻¹) μ a b := by
  sorry

lemma intervalIntegrable_inv_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (x^2)⁻¹) μ a b := by
  sorry

lemma intervalIntegrable_inv_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (|x|)⁻¹) μ a b := by
  sorry

lemma intervalIntegrable_inv_add_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x => (c + x^2)⁻¹) μ a b := by
  sorry

lemma intervalIntegrable_one_div_add_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x => (1 : ℝ) / (c + x^2)) μ a b := by
  sorry

lemma intervalIntegrable_arctan {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable Real.arctan μ a b := by
  sorry

lemma intervalIntegrable_tan_of_no_odd_pi {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ}
    (h : ∀ k : ℤ, (Real.pi / 2 + k * Real.pi) ∉ [[a, b]]) :
    IntervalIntegrable Real.tan μ a b := by
  sorry

lemma intervalIntegrable_sin_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.sin x ^ 2) μ a b := by
  sorry

lemma intervalIntegrable_cos_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.cos x ^ 2) μ a b := by
  sorry

lemma intervalIntegrable_sin_mul_cos {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.sin x * Real.cos x) μ a b := by
  sorry

lemma intervalIntegrable_sin_pow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) :
    IntervalIntegrable (fun x => Real.sin x ^ n) μ a b := by
  sorry

lemma intervalIntegrable_cos_pow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) :
    IntervalIntegrable (fun x => Real.cos x ^ n) μ a b := by
  sorry

lemma intervalIntegrable_sin_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} :
    IntervalIntegrable (fun x => Real.sin x * x ^ r) μ a b := by
  sorry

lemma intervalIntegrable_cos_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} :
    IntervalIntegrable (fun x => Real.cos x * x ^ r) μ a b := by
  sorry

lemma intervalIntegrable_exp_mul_sin {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.exp x * Real.sin x) μ a b := by
  sorry

lemma intervalIntegrable_exp_mul_cos {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.exp x * Real.cos x) μ a b := by
  sorry

lemma intervalIntegrable_id_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => x^2) μ a b := by
  sorry

lemma intervalIntegrable_id_cubed {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => x^3) μ a b := by
  sorry

lemma intervalIntegrable_polynomial {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (p : Polynomial) :
    IntervalIntegrable (fun x => p.eval x) μ a b := by
  sorry

lemma intervalIntegrable_sum {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {ι} (f : ι → ℝ → ℝ)
    (hf : ∀ i, IntervalIntegrable (f i) μ a b) :
    IntervalIntegrable (fun x => ∑ i, f i x) μ a b := by
  sorry

lemma intervalIntegrable_finset_sum {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {ι} (s : Finset ι) (f : ι → ℝ → ℝ)
    (hf : ∀ i ∈ s, IntervalIntegrable (f i) μ a b) :
    IntervalIntegrable (fun x => ∑ i in s, f i x) μ a b := by
  sorry

lemma intervalIntegrable_prod {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {ι} (s : Finset ι) (f : ι → ℝ → ℝ)
    (hf : ∀ i ∈ s, IntervalIntegrable (f i) μ a b)
    (hbounded : ∀ i ∈ s, ∀ᵐ x ∂μ.restrict (Ioc a b), |f i x| ≤ 1) :
    IntervalIntegrable (fun x => ∏ i in s, f i x) μ a b := by
  sorry

lemma intervalIntegrable_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => |f x|) μ a b := by
  sorry

lemma intervalIntegrable_of_le {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c d : ℝ} {f : ℝ → ℝ}
    (h₁ : IntervalIntegrable f μ a b) (h₂ : [a, b] ⊆ [c, d]) :
    IntervalIntegrable f μ c d := by
  sorry

lemma intervalIntegrable_indicator {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (s : Set ℝ) {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (s.indicator f) μ a b := by
  sorry

lemma intervalIntegrable_const_add {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => f x + c) μ a b := by
  sorry

lemma intervalIntegrable_add_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => c + f x) μ a b := by
  sorry

lemma intervalIntegrable_const_sub {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => c - f x) μ a b := by
  sorry

lemma intervalIntegrable_sub_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => f x - c) μ a b := by
  sorry

lemma intervalIntegrable_id_mul {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => x * f x) μ a b := by
  sorry

lemma intervalIntegrable_mul_id {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => f x * x) μ a b := by
  sorry

lemma intervalIntegrable_comp_affine {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ} {α β : ℝ}
    (hf : IntervalIntegrable f μ (α * a + β) (α * b + β)) :
    IntervalIntegrable (fun x => f (α * x + β)) μ a b := by
  sorry

lemma intervalIntegrable_log_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (Real.log x)^2) μ a b := by
  sorry

lemma intervalIntegrable_log_abs_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (Real.log |x|)^2) μ a b := by
  sorry

lemma intervalIntegrable_log_mul_id {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x * Real.log x) μ a b := by
  sorry

lemma intervalIntegrable_log_div_id {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log x / x) μ a b := by
  sorry

lemma intervalIntegrable_log_abs_div_id {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log |x| / x) μ a b := by
  sorry

lemma intervalIntegrable_inv_one_add_sq_shift {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => (1 + (x - c)^2)⁻¹) μ a b := by
  sorry

lemma intervalIntegrable_one_div_one_add_sq_shift {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => 1 / (1 + (x - c)^2)) μ a b := by
  sorry

lemma intervalIntegrable_cpow_re {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ}
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => ((x : ℂ) ^ r).re) μ a b := by
  sorry

lemma intervalIntegrable_cpow_im {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ}
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => ((x : ℂ) ^ r).im) μ a b := by
  sorry

lemma intervalIntegrable_cpow_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ}
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => Complex.abs ((x : ℂ) ^ r)) μ a b := by
  sorry

lemma intervalIntegrable_const_mul_cpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ} (c : ℂ)
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => c * (x : ℂ) ^ r) μ a b := by
  sorry

lemma integrableOn_Ioo_cpow_abs_iff {s : ℂ} {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x : ℝ => Complex.abs ((x : ℂ) ^ s)) (Ioo 0 t) ↔ -1 < s.re := by
  sorry

lemma integrableOn_Ioc_cpow_iff {s : ℂ} {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x : ℝ => (x : ℂ) ^ s) (Ioc 0 t) ↔ -1 < s.re := by
  sorry

lemma integrableOn_Icc_cpow_iff {s : ℂ} {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x : ℝ => (x : ℂ) ^ s) (Icc 0 t) ↔ -1 < s.re := by
  sorry

lemma intervalIntegrable_real_part {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℂ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => (f x).re) μ a b := by
  sorry

lemma intervalIntegrable_imag_part {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℂ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => (f x).im) μ a b := by
  sorry

lemma intervalIntegrable_of_integrableOn_Icc {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (h : IntegrableOn f (Icc (min a b) (max a b)) μ) :
    IntervalIntegrable f μ a b := by
  sorry

lemma intervalIntegrable_iff_integrableOn_uIcc {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ} :
    IntervalIntegrable f μ a b ↔ IntegrableOn f [[a, b]] μ := by
  sorry

lemma intervalIntegrable_max {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f g : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) (hg : IntervalIntegrable g μ a b) :
    IntervalIntegrable (fun x => max (f x) (g x)) μ a b := by
  sorry

lemma intervalIntegrable_min {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f g : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) (hg : IntervalIntegrable g μ a b) :
    IntervalIntegrable (fun x => min (f x) (g x)) μ a b := by
  sorry

lemma intervalIntegrable_clamp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c d : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => Real.clamp c d (f x)) μ a b := by
  sorry

lemma intervalIntegrable_sign_mul {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => Real.sign (f x) * f x) μ a b := by
  sorry

lemma intervalIntegrable_log_one_plus_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.log (1 + x^2)) μ a b := by
  sorry

lemma intervalIntegrable_log_abs_one_plus_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.log |1 + x^2|) μ a b := by
  sorry

lemma intervalIntegrable_log_one_add_pow_two {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.log (1 + x^2)) μ a b := by
  sorry

lemma intervalIntegrable_sqrt {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable Real.sqrt μ a b := by
  sorry

lemma intervalIntegrable_sqrt_comp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f [[a, b]]) (h0 : ∀ x ∈ [[a, b]], 0 ≤ f x) :
    IntervalIntegrable (fun x => Real.sqrt (f x)) μ a b := by
  sorry
