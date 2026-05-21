import Mathlib

lemma Real.rpow_neg_two (x : ℝ) : x ^ (-2 : ℝ) = (x ^ 2)⁻¹ := by
  sorry

lemma Real.rpow_half (x : ℝ) (hx : 0 ≤ x) : x ^ (1 / 2 : ℝ) = √x := by
  sorry

lemma Real.rpow_inv_two (x : ℝ) (hx : 0 ≤ x) : x ^ (2⁻¹ : ℝ) = √x := by
  sorry

lemma Real.sqrt_eq_rpow_two_inv (x : ℝ) (hx : 0 ≤ x) : √x = x ^ (2⁻¹ : ℝ) := by
  sorry

lemma Real.rpow_mul_rpow {x y z : ℝ} (hx : 0 ≤ x) :
    (x ^ y) * (x ^ z) = x ^ (y + z) := by
  sorry

lemma Real.rpow_inv_rpow_mul {x y : ℝ} (hx : 0 ≤ x) (hy : y ≠ 0) :
    (x ^ y) * (x ^ (-y)) = 1 := by
  sorry

lemma Real.rpow_mul_comm {x y z : ℝ} (hx : 0 ≤ x) :
    x ^ (y * z) = x ^ (z * y) := by
  sorry

lemma Real.rpow_pow {x : ℝ} (hx : 0 ≤ x) (y : ℝ) (n : ℕ) :
    (x ^ y) ^ n = x ^ (y * n) := by
  sorry

lemma Real.rpow_zpow {x : ℝ} (hx : 0 ≤ x) (y : ℝ) (n : ℤ) :
    (x ^ y) ^ n = x ^ (y * n) := by
  sorry

lemma Real.rpow_two_mul (x y : ℝ) :
    (x ^ 2) * (y ^ 2) = (x * y) ^ 2 := by
  sorry

lemma Real.rpow_inv_mul_rpow {x y z : ℝ} (hx : 0 ≤ x) :
    (x ^ y)⁻¹ * (x ^ z) = x ^ (z - y) := by
  sorry

lemma Real.rpow_abs (x y : ℝ) :
    |x| ^ y = (abs x) ^ y := by
  sorry

lemma Real.rpow_abs_self {x y : ℝ} (hx : 0 ≤ x) :
    |x| ^ y = x ^ y := by
  sorry

lemma Real.rpow_inv_natCast (x : ℝ) (n : ℕ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  sorry

lemma Real.rpow_inv_intCast (x : ℝ) (n : ℤ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  sorry

lemma Real.rpow_le_rpow_of_le_one {x y z : ℝ}
    (hx₀ : 0 ≤ x) (hx₁ : x ≤ 1) (hxy : y ≤ z) :
    x ^ z ≤ x ^ y := by
  sorry

lemma Real.rpow_lt_rpow_of_lt_one {x y z : ℝ}
    (hx₀ : 0 < x) (hx₁ : x < 1) (hyz : y < z) :
    x ^ z < x ^ y := by
  sorry

lemma Real.rpow_strictMonoOn_Ioi {r : ℝ} (hr : 0 < r) :
    StrictMonoOn (fun x : ℝ => x ^ r) (Set.Ioi 0) := by
  sorry

lemma Real.rpow_strictAntiOn_Ioi {r : ℝ} (hr : r < 0) :
    StrictAntiOn (fun x : ℝ => x ^ r) (Set.Ioi 0) := by
  sorry

lemma Real.rpow_le_rpow_of_nonpos_exponent {x y z : ℝ}
    (hx : 0 < x) (hxy : x ≤ y) (hz : z ≤ 0) :
    y ^ z ≤ x ^ z := by
  sorry

lemma Real.rpow_lt_rpow_of_pos {x y z : ℝ}
    (hx : 0 < x) (hxy : x < y) (hz : 0 < z) :
    x ^ z < y ^ z := by
  sorry

lemma Real.rpow_le_rpow_of_ge_one {x y z : ℝ}
    (hx : 1 ≤ x) (hxy : y ≤ z) :
    x ^ y ≤ x ^ z := by
  sorry

lemma Real.rpow_lt_rpow_of_gt_one {x y z : ℝ}
    (hx : 1 < x) (hxy : y < z) :
    x ^ y < x ^ z := by
  sorry

lemma Real.rpow_le_rpow_iff_of_pos {x : ℝ} (hx : 0 < x) (hz : 0 < z) :
    x ^ y ≤ x ^ z ↔ y ≤ z := by
  sorry

lemma Real.rpow_lt_rpow_iff_of_pos {x : ℝ} (hx : 0 < x) (hz : 0 < z) :
    x ^ y < x ^ z ↔ y < z := by
  sorry

lemma Real.rpow_le_rpow_iff_of_between (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) (hz : z < 0) :
    x ^ z ≤ x ^ y ↔ y ≤ z := by
  sorry

lemma Real.rpow_lt_rpow_iff_of_between (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) (hz : z < 0) :
    x ^ z < x ^ y ↔ y < z := by
  sorry

lemma Real.rpow_eq_iff_eq_log {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x ^ z = y ↔ z * log x = log y := by
  sorry

lemma Real.rpow_eq_one_iff_of_pos {x y : ℝ} (hx : 0 < x) :
    x ^ y = 1 ↔ y = 0 ∨ x = 1 := by
  sorry

lemma Real.rpow_eq_self_iff (x y : ℝ) (hx : 0 < x) :
    x ^ y = x ↔ y = 1 ∨ x = 1 := by
  sorry

lemma Real.one_lt_rpow_iff_of_one_lt {x y : ℝ} (hx : 1 < x) :
    1 < x ^ y ↔ 0 < y := by
  sorry

lemma Real.rpow_lt_neg_one_iff (x y : ℝ) (hx : x < -1) :
    x ^ y < -1 ↔ 0 < y := by
  sorry

lemma Real.neg_one_lt_rpow_iff (x y : ℝ) (hx : -1 < x) :
    -1 < x ^ y ↔ 0 ≤ y := by
  sorry

lemma Real.rpow_natCast_le_rpow_natCast {x : ℝ} (hx : 0 ≤ x) {m n : ℕ} (hmn : m ≤ n) :
    x ^ (m : ℝ) ≤ x ^ (n : ℝ) := by
  sorry

lemma Real.rpow_natCast_lt_rpow_natCast {x : ℝ} (hx : 1 < x) {m n : ℕ} (hmn : m < n) :
    x ^ (m : ℝ) < x ^ (n : ℝ) := by
  sorry

lemma Real.rpow_natCast_antitone_of_lt_one {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    Antitone fun n : ℕ => x ^ (n : ℝ) := by
  sorry

lemma Real.rpow_natCast_strictAnti_of_lt_one {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    StrictAnti fun n : ℕ => x ^ (n : ℝ) := by
  sorry

lemma Real.rpow_natCast_strictMono_of_gt_one {x : ℝ} (hx : 1 < x) :
    StrictMono fun n : ℕ => x ^ (n : ℝ) := by
  sorry

lemma Real.rpow_natCast_tendsto_atTop_of_lt_one {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    Filter.Tendsto (fun n : ℕ => x ^ (n : ℝ)) Filter.atTop (𝓝 0) := by
  sorry

lemma Real.rpow_natCast_tendsto_atTop_of_gt_one {x : ℝ} (hx : 1 < x) :
    Filter.Tendsto (fun n : ℕ => x ^ (n : ℝ)) Filter.atTop Filter.atTop := by
  sorry

lemma Real.rpow_natCast_tendsto_one_of_abs_lt_one {x : ℝ} (hx : |x| < 1) :
    Filter.Tendsto (fun n : ℕ => x ^ (n : ℝ)) Filter.atTop (𝓝 0) := by
  sorry

lemma Real.rpow_add_natCast (x y : ℝ) (n : ℕ) :
    (x + y) ^ (n : ℝ) = (x + y) ^ n := by
  sorry

lemma Real.rpow_nonpos {x y : ℝ} (hx : x ≤ 0) (hy : 0 < y) :
    x ^ y ≤ 0 := by
  sorry

lemma Real.rpow_strictMonoOn_Ici {r : ℝ} (hr : 0 < r) :
    StrictMonoOn (fun x : ℝ => x ^ r) (Set.Ici 0) := by
  sorry

lemma Real.rpow_strictAntiOn_Ici {r : ℝ} (hr : r < 0) :
    StrictAntiOn (fun x : ℝ => x ^ r) (Set.Ici 0) := by
  sorry

lemma Real.rpow_pos_of_nonzero {x y : ℝ} (hx : x ≠ 0) :
    0 < x ^ y ∨ x ^ y < 0 := by
  sorry

lemma Real.rpow_eq_rpow_iff {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x ^ z = y ^ z ↔ x = y := by
  sorry

lemma Real.rpow_injective_of_pos {x : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) :
    Function.Injective fun y : ℝ => x ^ y := by
  sorry

lemma Real.rpow_injective_of_pos' {x : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) :
    Set.InjOn (fun y : ℝ => x ^ y) Set.univ := by
  sorry

lemma Real.rpow_injOn_Ioi (x : ℝ) (hx0 : 0 < x) (hx1 : x ≠ 1) :
    Set.InjOn (fun y : ℝ => x ^ y) (Set.Ioi 0) := by
  sorry

lemma Real.rpow_le_one_iff_of_between (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) :
    x ^ y ≤ 1 ↔ 0 ≤ y := by
  sorry

lemma Real.one_le_rpow_iff_of_between (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) :
    1 ≤ x ^ y ↔ y ≤ 0 := by
  sorry

lemma Real.rpow_lt_rpow_iff_log {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x ^ z < y ^ z ↔ log x < log y := by
  sorry

lemma Real.rpow_le_rpow_iff_log {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    x ^ z ≤ y ^ z ↔ log x ≤ log y := by
  sorry

lemma Real.log_rpow_natCast {x : ℝ} (hx : 0 < x) (n : ℕ) :
    log (x ^ (n : ℝ)) = (n : ℝ) * log x := by
  sorry

lemma Real.log_rpow_intCast {x : ℝ} (hx : 0 < x) (n : ℤ) :
    log (x ^ (n : ℝ)) = (n : ℝ) * log x := by
  sorry

lemma Real.rpow_log (x : ℝ) (hx : 0 < x) : (Real.exp 1) ^ log x = x := by
  sorry

lemma Real.rpow_log_base (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) :
    a ^ (log x / log a) = x := by
  sorry

lemma Real.log_rpow_base (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) :
    log_a a (a ^ x) = x := by
  sorry

lemma Real.rpow_mul_add (x y z t : ℝ) (hx : 0 ≤ x) :
    x ^ (y * (z + t)) = (x ^ (y * z)) * (x ^ (y * t)) := by
  sorry

lemma Real.rpow_add_mul (x y z t : ℝ) (hx : 0 ≤ x) :
    x ^ ((y + z) * t) = (x ^ (y * t)) * (x ^ (z * t)) := by
  sorry

lemma Real.rpow_add_add (x y z t : ℝ) (hx : 0 ≤ x) :
    x ^ (y + z + t) = x ^ y * x ^ z * x ^ t := by
  sorry

lemma Real.rpow_mul_pow {x : ℝ} (hx : 0 ≤ x) (y : ℝ) (n : ℕ) :
    (x ^ (y * n)) = (x ^ y) ^ n := by
  sorry

lemma Real.rpow_mul_zpow {x : ℝ} (hx : 0 ≤ x) (y : ℝ) (n : ℤ) :
    (x ^ (y * n)) = (x ^ y) ^ n := by
  sorry

lemma Real.rpow_neg_intCast (x : ℝ) (n : ℤ) :
    x ^ (-n : ℝ) = x ^ (-n : ℤ) := by
  sorry

lemma Real.rpow_add_log_exp (x y : ℝ) :
    exp x ^ y = exp (x * y) := by
  sorry

lemma Real.rpow_le_rpow_of_nonneg_base {x y z : ℝ}
    (hx : 0 ≤ x) (hxy : x ≤ y) (hz : 0 ≤ z) :
    x ^ z ≤ y ^ z := by
  sorry

lemma Real.rpow_le_rpow_of_le_one_exponent_nonneg {x y z : ℝ}
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (hxy : y ≤ z) :
    x ^ z ≤ x ^ y := by
  sorry

lemma Real.rpow_mem_Icc_of_mem_Icc {x : ℝ} (hx : x ∈ Set.Icc 0 1) (y : ℝ) (hy : 0 ≤ y) :
    x ^ y ∈ Set.Icc 0 1 := by
  sorry

lemma Real.rpow_mem_Ioi (x : ℝ) (hx : 0 < x) (y : ℝ) :
    x ^ y ∈ Set.Ioi 0 := by
  sorry

lemma Real.rpow_mem_Icc {x : ℝ} (hx : 0 ≤ x) (y : ℝ) :
    x ^ y ∈ Set.Icc 0 (max 1 (x ^ y)) := by
  sorry

lemma Real.rpow_continuous_at {x y : ℝ} :
    ContinuousAt (fun p : ℝ × ℝ => p.1 ^ p.2) (x, y) := by
  sorry

lemma Real.rpow_continuous_on (s : Set (ℝ × ℝ)) :
    ContinuousOn (fun p : ℝ × ℝ => p.1 ^ p.2) s := by
  sorry

lemma Real.rpow_measurable :
    Measurable fun p : ℝ × ℝ => p.1 ^ p.2 := by
  sorry

lemma Real.rpow_ae_measurable {α : Type*} [MeasurableSpace α] (f g : α → ℝ) :
    AEMeasurable (fun x => f x ^ g x) := by
  sorry

lemma Real.rpow_integrable_of_bdd {α : Type*} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f g : α → ℝ}
    (hf : MeasureTheory.Integrable f μ)
    (hg : MeasureTheory.EssBounded g μ) :
    MeasureTheory.Integrable (fun x => f x ^ g x) μ := by
  sorry

lemma Real.rpow_smul (a x y : ℝ) :
    (a • x) ^ y = (a : ℝ) ^ y * x ^ y := by
  sorry

lemma Real.rpow_clamp (x y : ℝ) (a b : ℝ) :
    (Real.clamp x a b) ^ y = Real.clamp (x ^ y) (a ^ y) (b ^ y) := by
  sorry

lemma Real.rpow_monotoneOn_Icc {r : ℝ} (hr : 0 ≤ r) :
    MonotoneOn (fun x : ℝ => x ^ r) (Set.Icc 0 1) := by
  sorry

lemma Real.rpow_antitoneOn_Icc {r : ℝ} (hr : r ≤ 0) :
    AntitoneOn (fun x : ℝ => x ^ r) (Set.Icc 0 1) := by
  sorry

lemma Real.rpow_sub_sub {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y - z) = x ^ y / x ^ z := by
  sorry

lemma Real.rpow_sub_add {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y - z) * x ^ z = x ^ y := by
  sorry

lemma Real.rpow_add_sub {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y + z) / x ^ z = x ^ y := by
  sorry

lemma Real.rpow_mul_rpow_eq {x y z : ℝ} (hx : 0 ≤ x) :
    (x ^ y) * (x ^ z) = x ^ (y + z) := by
  sorry

lemma Real.rpow_le_mul_rpow {x y z : ℝ} (hx : 0 ≤ x) (hz : 0 ≤ z) :
    x ^ (y + z) ≤ x ^ y * x ^ z := by
  sorry

lemma Real.rpow_nonneg_iff {x y : ℝ} :
    0 ≤ x ^ y ↔ x ≠ 0 ∨ y = 0 ∨ 0 ≤ x := by
  sorry

lemma Real.rpow_pos_iff {x y : ℝ} :
    0 < x ^ y ↔ (0 < x ∨ x < 0 ∧ ¬IsInt y) := by
  sorry

lemma Real.rpow_neg_iff {x y : ℝ} :
    x ^ y < 0 ↔ x < 0 ∧ IsInt y := by
  sorry

lemma Real.rpow_eq_realMulLog (x y : ℝ) (hx : 0 < x) :
    log (x ^ y) = y * log x := by
  sorry

lemma Real.rpow_log_rpow (x y : ℝ) (hx : 0 < x) (hy : y ≠ 0) :
    (x ^ y) ^ (1 / y) = x := by
  sorry

lemma Real.rpow_log_rpow' (x y : ℝ) (hx : 0 < x) (hy : y ≠ 0) :
    (x ^ y) ^ (y⁻¹) = x := by
  sorry

lemma Real.rpow_mul_rpow_inv {x : ℝ} (hx : 0 < x) (y : ℝ) :
    x ^ y * x ^ (-y) = 1 := by
  sorry

lemma Real.rpow_inv_mul_rpow' {x : ℝ} (hx : 0 < x) (y : ℝ) :
    x ^ (-y) * x ^ y = 1 := by
  sorry

lemma Real.rpow_eq_inv_iff {x y : ℝ} (hx : 0 < x) :
    x ^ y = x⁻¹ ↔ y = -1 := by
  sorry

lemma Real.rpow_add_eq_one_iff {x y : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) :
    x ^ y + x ^ (-y) = 2 ↔ y = 0 := by
  sorry

lemma Real.rpow_even_mul_self (x : ℝ) (n : ℕ) :
    x ^ (2 * n : ℝ) = (x ^ (n : ℝ)) ^ 2 := by
  sorry

lemma Real.rpow_odd_mul_self (x : ℝ) (n : ℕ) :
    x ^ (2 * n + 1 : ℝ) = (x ^ (2 * n : ℝ)) * x := by
  sorry

lemma Real.rpow_even_nonneg (x : ℝ) (n : ℕ) :
    0 ≤ x ^ (2 * n : ℝ) := by
  sorry

lemma Real.rpow_even_abs (x : ℝ) (n : ℕ) :
    x ^ (2 * n : ℝ) = |x| ^ (2 * n : ℝ) := by
  sorry

lemma Real.rpow_odd_sign (x : ℝ) (n : ℕ) :
    x ^ (2 * n + 1 : ℝ) = (|x| ^ (2 * n + 1 : ℝ)) * sign x := by
  sorry

lemma Real.rpow_eq_zero_iff' {x y : ℝ} :
    x ^ y = 0 ↔ x = 0 ∧ y ≠ 0 := by
  sorry

lemma Real.rpow_nonzero_iff {x y : ℝ} :
    x ^ y ≠ 0 ↔ x ≠ 0 ∨ y = 0 := by
  sorry

lemma Real.rpow_mul_rpow_le {x : ℝ} (hx : 0 ≤ x) (y z : ℝ) :
    x ^ (y + z) ≤ x ^ y * x ^ z := by
  sorry

lemma Real.rpow_one_div (x : ℝ) (y : ℝ) :
    x ^ (1 / y) = x ^ (y⁻¹) := by
  sorry

lemma Real.rpow_div (x : ℝ) (y z : ℝ) :
    x ^ (y / z) = x ^ (y * z⁻¹) := by
  sorry

lemma Real.rpow_div_natCast (x : ℝ) (y : ℝ) (n : ℕ) :
    x ^ (y / n) = x ^ (y * (n⁻¹ : ℝ)) := by
  sorry

lemma Real.rpow_div_intCast (x : ℝ) (y : ℝ) (n : ℤ) :
    x ^ (y / n) = x ^ (y * (n⁻¹ : ℝ)) := by
  sorry
