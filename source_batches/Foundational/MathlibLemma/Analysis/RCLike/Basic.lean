import Mathlib

lemma RCLike.re_mul_I (K : Type*) [RCLike K] (z : K) : RCLike.re (z * RCLike.I) = - RCLike.im z := by
  sorry

lemma RCLike.im_mul_I (K : Type*) [RCLike K] (z : K) : RCLike.im (z * RCLike.I) = RCLike.re z := by
  sorry

lemma RCLike.re_I (K : Type*) [RCLike K] : RCLike.re (RCLike.I : K) = 0 := by
  sorry

lemma RCLike.im_I (K : Type*) [RCLike K] : RCLike.im (RCLike.I : K) ≠ 0 ∨ RCLike.I = (0 : K) := by
  sorry

lemma RCLike.re_conj (K : Type*) [RCLike K] (z : K) :
    RCLike.re (RCLike.conj z) = RCLike.re z := by
  sorry

lemma RCLike.im_conj (K : Type*) [RCLike K] (z : K) :
    RCLike.im (RCLike.conj z) = - RCLike.im z := by
  sorry

lemma RCLike.re_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    RCLike.re (RCLike.ofReal x : K) = x := by
  sorry

lemma RCLike.im_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    RCLike.im (RCLike.ofReal x : K) = 0 := by
  sorry

lemma RCLike.re_add (K : Type*) [RCLike K] (z w : K) :
    RCLike.re (z + w) = RCLike.re z + RCLike.re w := by
  sorry

lemma RCLike.im_add (K : Type*) [RCLike K] (z w : K) :
    RCLike.im (z + w) = RCLike.im z + RCLike.im w := by
  sorry

lemma RCLike.re_sub (K : Type*) [RCLike K] (z w : K) :
    RCLike.re (z - w) = RCLike.re z - RCLike.re w := by
  sorry

lemma RCLike.im_sub (K : Type*) [RCLike K] (z w : K) :
    RCLike.im (z - w) = RCLike.im z - RCLike.im w := by
  sorry

lemma RCLike.re_neg (K : Type*) [RCLike K] (z : K) :
    RCLike.re (-z) = - RCLike.re z := by
  sorry

lemma RCLike.im_neg (K : Type*) [RCLike K] (z : K) :
    RCLike.im (-z) = - RCLike.im z := by
  sorry

lemma RCLike.re_conj_eq_re (K : Type*) [RCLike K] (z : K) :
    RCLike.re (RCLike.conj z) = RCLike.re z := by
  sorry

lemma RCLike.im_conj_eq_neg_im (K : Type*) [RCLike K] (z : K) :
    RCLike.im (RCLike.conj z) = - RCLike.im z := by
  sorry

lemma RCLike.conj_involutive (K : Type*) [RCLike K] :
    Function.Involutive (RCLike.conj : K → K) := by
  sorry

lemma RCLike.conj_injective (K : Type*) [RCLike K] :
    Function.Injective (RCLike.conj : K → K) := by
  sorry

lemma RCLike.conj_surjective (K : Type*) [RCLike K] :
    Function.Surjective (RCLike.conj : K → K) := by
  sorry

lemma RCLike.conj_bijective (K : Type*) [RCLike K] :
    Function.Bijective (RCLike.conj : K → K) := by
  sorry

lemma RCLike.conj_eq_iff (K : Type*) [RCLike K] (z w : K) :
    RCLike.conj z = RCLike.conj w ↔ z = w := by
  sorry

lemma RCLike.conj_eq_self_iff_real (K : Type*) [RCLike K] (z : K) :
    RCLike.conj z = z ↔ ∃ r : ℝ, (r : K) = z := by
  sorry

lemma RCLike.re_of_real_smul (K : Type*) [RCLike K] (x : ℝ) (z : K) :
    RCLike.re ((x : K) * z) = x * RCLike.re z := by
  sorry

lemma RCLike.im_of_real_smul (K : Type*) [RCLike K] (x : ℝ) (z : K) :
    RCLike.im ((x : K) * z) = x * RCLike.im z := by
  sorry

lemma RCLike.re_smul_real {K E : Type*} [RCLike K] [NormedAddCommGroup E] [NormedSpace K E]
    (x : ℝ) (z : K) :
    RCLike.re (x • z : K) = x * RCLike.re z := by
  sorry

lemma RCLike.im_smul_real {K E : Type*} [RCLike K] [NormedAddCommGroup E] [NormedSpace K E]
    (x : ℝ) (z : K) :
    RCLike.im (x • z : K) = x * RCLike.im z := by
  sorry

lemma RCLike.re_mul_self_add_im_mul_self (K : Type*) [RCLike K] (z : K) :
    RCLike.re z * RCLike.re z + RCLike.im z * RCLike.im z = RCLike.normSq z := by
  sorry

lemma RCLike.normSq_eq_norm_sq (K : Type*) [RCLike K] (z : K) :
    RCLike.normSq z = ‖z‖ ^ 2 := by
  sorry

lemma RCLike.normSq_nonneg' (K : Type*) [RCLike K] (z : K) :
    0 ≤ RCLike.normSq z := by
  sorry

lemma RCLike.normSq_real (x : ℝ) :
    RCLike.normSq (x : ℝ) = x * x := by
  sorry

lemma RCLike.normSq_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    RCLike.normSq (RCLike.ofReal x : K) = x * x := by
  sorry

lemma RCLike.normSq_conj_eq (K : Type*) [RCLike K] (z : K) :
    RCLike.normSq (RCLike.conj z) = RCLike.normSq z := by
  sorry

lemma RCLike.normSq_mul' (K : Type*) [RCLike K] (z w : K) :
    RCLike.normSq (z * w) = RCLike.normSq z * RCLike.normSq w := by
  sorry

lemma RCLike.normSq_inv' (K : Type*) [RCLike K] (z : K) :
    RCLike.normSq z⁻¹ = (RCLike.normSq z)⁻¹ := by
  sorry

lemma RCLike.normSq_div' (K : Type*) [RCLike K] (z w : K) :
    RCLike.normSq (z / w) = RCLike.normSq z / RCLike.normSq w := by
  sorry

lemma RCLike.re_mul_conj (K : Type*) [RCLike K] (z : K) :
    RCLike.re (z * RCLike.conj z) = ‖z‖ ^ 2 := by
  sorry

lemma RCLike.im_mul_conj (K : Type*) [RCLike K] (z : K) :
    RCLike.im (z * RCLike.conj z) = 0 := by
  sorry

lemma RCLike.re_conj_mul (K : Type*) [RCLike K] (z : K) :
    RCLike.re (RCLike.conj z * z) = ‖z‖ ^ 2 := by
  sorry

lemma RCLike.im_conj_mul (K : Type*) [RCLike K] (z : K) :
    RCLike.im (RCLike.conj z * z) = 0 := by
  sorry

lemma RCLike.re_pow_two (K : Type*) [RCLike K] (z : K) :
    RCLike.re (z ^ 2) =
      RCLike.re z * RCLike.re z - RCLike.im z * RCLike.im z := by
  sorry

lemma RCLike.im_pow_two (K : Type*) [RCLike K] (z : K) :
    RCLike.im (z ^ 2) =
      2 * RCLike.re z * RCLike.im z := by
  sorry

lemma RCLike.re_pow (K : Type*) [RCLike K] (z : K) (n : ℕ) :
    RCLike.re (z ^ n) =
      (∑ k in Finset.range (n + 1),
        RCLike.re z ^ k * RCLike.im z ^ (n - k) *
          ((-1) ^ ((n - k) / 2))) := by
  sorry

lemma RCLike.im_pow (K : Type*) [RCLike K] (z : K) (n : ℕ) :
    RCLike.im (z ^ n) =
      (∑ k in Finset.range (n + 1),
        RCLike.re z ^ k * RCLike.im z ^ (n - k) *
          ((-1) ^ ((n - k - 1) / 2))) := by
  sorry

lemma RCLike.re_inv (K : Type*) [RCLike K] (z : K) :
    RCLike.re z⁻¹ = RCLike.re z / RCLike.normSq z := by
  sorry

lemma RCLike.im_inv (K : Type*) [RCLike K] (z : K) :
    RCLike.im z⁻¹ = - RCLike.im z / RCLike.normSq z := by
  sorry

lemma RCLike.re_div (K : Type*) [RCLike K] (z w : K) :
    RCLike.re (z / w) =
      (RCLike.re z * RCLike.re w + RCLike.im z * RCLike.im w) / RCLike.normSq w := by
  sorry

lemma RCLike.im_div (K : Type*) [RCLike K] (z w : K) :
    RCLike.im (z / w) =
      (RCLike.im z * RCLike.re w - RCLike.re z * RCLike.im w) / RCLike.normSq w := by
  sorry

lemma RCLike.norm_conj' (K : Type*) [RCLike K] (z : K) :
    ‖RCLike.conj z‖ = ‖z‖ := by
  sorry

lemma RCLike.nnnorm_conj' (K : Type*) [RCLike K] (z : K) :
    ‖RCLike.conj z‖₊ = ‖z‖₊ := by
  sorry

lemma RCLike.enorm_conj' (K : Type*) [RCLike K] (z : K) :
    ‖RCLike.conj z‖ₑ = ‖z‖ₑ := by
  sorry

lemma RCLike.abs_re_le_norm' (K : Type*) [RCLike K] (z : K) :
    |RCLike.re z| ≤ ‖z‖ := by
  sorry

lemma RCLike.abs_im_le_norm' (K : Type*) [RCLike K] (z : K) :
    |RCLike.im z| ≤ ‖z‖ := by
  sorry

lemma RCLike.norm_re_le_norm' (K : Type*) [RCLike K] (z : K) :
    ‖RCLike.re z‖ ≤ ‖z‖ := by
  sorry

lemma RCLike.norm_im_le_norm' (K : Type*) [RCLike K] (z : K) :
    ‖RCLike.im z‖ ≤ ‖z‖ := by
  sorry

lemma RCLike.re_le_norm' (K : Type*) [RCLike K] (z : K) :
    RCLike.re z ≤ ‖z‖ := by
  sorry

lemma RCLike.im_le_norm' (K : Type*) [RCLike K] (z : K) :
    RCLike.im z ≤ ‖z‖ := by
  sorry

lemma RCLike.norm_eq_sqrt_normSq (K : Type*) [RCLike K] (z : K) :
    ‖z‖ = Real.sqrt (RCLike.normSq z) := by
  sorry

lemma RCLike.normSq_eq_mul_conj (K : Type*) [RCLike K] (z : K) :
    (RCLike.normSq z : K) = z * RCLike.conj z := by
  sorry

lemma RCLike.conj_mul_eq_normSq (K : Type*) [RCLike K] (z : K) :
    RCLike.conj z * z = (RCLike.normSq z : K) := by
  sorry

lemma RCLike.conj_zero (K : Type*) [RCLike K] :
    RCLike.conj (0 : K) = 0 := by
  sorry

lemma RCLike.conj_one (K : Type*) [RCLike K] :
    RCLike.conj (1 : K) = 1 := by
  sorry

lemma RCLike.conj_add (K : Type*) [RCLike K] (z w : K) :
    RCLike.conj (z + w) = RCLike.conj z + RCLike.conj w := by
  sorry

lemma RCLike.conj_sub (K : Type*) [RCLike K] (z w : K) :
    RCLike.conj (z - w) = RCLike.conj z - RCLike.conj w := by
  sorry

lemma RCLike.conj_mul (K : Type*) [RCLike K] (z w : K) :
    RCLike.conj (z * w) = RCLike.conj z * RCLike.conj w := by
  sorry

lemma RCLike.conj_inv' (K : Type*) [RCLike K] (z : K) :
    RCLike.conj z⁻¹ = (RCLike.conj z)⁻¹ := by
  sorry

lemma RCLike.conj_div' (K : Type*) [RCLike K] (z w : K) :
    RCLike.conj (z / w) = RCLike.conj z / RCLike.conj w := by
  sorry

lemma RCLike.conj_pow (K : Type*) [RCLike K] (z : K) (n : ℕ) :
    RCLike.conj (z ^ n) = (RCLike.conj z) ^ n := by
  sorry

lemma RCLike.conj_zsmul (K : Type*) [RCLike K] (z : K) (n : ℤ) :
    RCLike.conj (n • z) = n • RCLike.conj z := by
  sorry

lemma RCLike.conj_smul_real (K : Type*) [RCLike K] (x : ℝ) (z : K) :
    RCLike.conj ((x : K) * z) = (x : K) * RCLike.conj z := by
  sorry

lemma RCLike.conj_map_sub (K : Type*) [RCLike K] (z w : K) :
    RCLike.conj (z - w) = RCLike.conj z - RCLike.conj w := by
  sorry

lemma RCLike.conj_eq_iff_re_im (K : Type*) [RCLike K] (z : K) :
    RCLike.conj z = z ↔ RCLike.im z = 0 := by
  sorry

lemma RCLike.isSelfAdjoint_iff_real (K : Type*) [RCLike K] (z : K) :
    IsSelfAdjoint z ↔ ∃ r : ℝ, (r : K) = z := by
  sorry

lemma RCLike.isSelfAdjoint_iff_conj_eq (K : Type*) [RCLike K] (z : K) :
    IsSelfAdjoint z ↔ RCLike.conj z = z := by
  sorry

lemma RCLike.isSelfAdjoint_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    IsSelfAdjoint (RCLike.ofReal x : K) := by
  sorry

lemma RCLike.isSelfAdjoint_re (K : Type*) [RCLike K] (z : K) :
    IsSelfAdjoint (RCLike.re z : K) := by
  sorry

lemma RCLike.isSelfAdjoint_I_mul_self (K : Type*) [RCLike K] (x : ℝ) :
    IsSelfAdjoint ((x : K) * RCLike.I) → x = 0 := by
  sorry

lemma RCLike.re_integral_eq_integral_re {K : Type*} [RCLike K]
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {f : α → K} (hf : Integrable f μ) :
    RCLike.re (∫ x, f x ∂μ) = ∫ x, RCLike.re (f x) ∂μ := by
  sorry

lemma RCLike.im_integral_eq_integral_im {K : Type*} [RCLike K]
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {f : α → K} (hf : Integrable f μ) :
    RCLike.im (∫ x, f x ∂μ) = ∫ x, RCLike.im (f x) ∂μ := by
  sorry

lemma RCLike.re_summable_iff {K : Type*} [RCLike K]
    {α : Type*} {f : α → K} :
    Summable f → Summable (fun a => (RCLike.re (f a) : ℝ)) := by
  sorry

lemma RCLike.im_summable_iff {K : Type*} [RCLike K]
    {α : Type*} {f : α → K} :
    Summable f → Summable (fun a => (RCLike.im (f a) : ℝ)) := by
  sorry

lemma RCLike.re_tsum {K : Type*} [RCLike K]
    {α : Type*} {f : α → K} (hf : Summable f) :
    RCLike.re (∑' a, f a) = ∑' a, RCLike.re (f a) := by
  sorry

lemma RCLike.im_tsum {K : Type*} [RCLike K]
    {α : Type*} {f : α → K} (hf : Summable f) :
    RCLike.im (∑' a, f a) = ∑' a, RCLike.im (f a) := by
  sorry

lemma RCLike.re_series_mul_conj_nonneg {K : Type*} [RCLike K]
    {α : Type*} (f : α → K) (hf : FiniteSupport f) :
    0 ≤ RCLike.re (∑ a, f a * RCLike.conj (f a)) := by
  sorry

lemma RCLike.re_linear_isometry_toReal (K : Type*) [RCLike K] :
    ∃ φ : K →ₗᵢ[ℝ] ℝ, ∀ z, φ z = RCLike.re z := by
  sorry

lemma RCLike.linearIsometry_ofNormEqOne {K : Type*} [RCLike K]
    (f : K →ₗ[ℝ] K) (h : ∀ z, ‖f z‖ = ‖z‖) :
    ∃ u : Kˣ, ∀ z, f z = (u : K) * z ∨ f z = (RCLike.conj (u : K)) * z := by
  sorry

lemma RCLike.re_normSq (K : Type*) [RCLike K] (z : K) :
    (RCLike.re (RCLike.normSq z : K)) = RCLike.normSq z := by
  sorry

lemma RCLike.im_normSq (K : Type*) [RCLike K] (z : K) :
    (RCLike.im (RCLike.normSq z : K)) = 0 := by
  sorry

lemma RCLike.normSq_le_iff_le (K : Type*) [RCLike K] (z w : K) :
    RCLike.normSq z ≤ RCLike.normSq w ↔ ‖z‖ ≤ ‖w‖ := by
  sorry

lemma RCLike.normSq_lt_iff_lt (K : Type*) [RCLike K] (z w : K) :
    RCLike.normSq z < RCLike.normSq w ↔ ‖z‖ < ‖w‖ := by
  sorry

lemma RCLike.re_comp_ofReal (K : Type*) [RCLike K] :
    RCLike.re ∘ (fun x : ℝ => (x : K)) = id := by
  sorry

lemma RCLike.im_comp_ofReal (K : Type*) [RCLike K] :
    RCLike.im ∘ (fun x : ℝ => (x : K)) = fun _ => (0 : ℝ) := by
  sorry

lemma RCLike.ofReal_comp_re (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.re z : K)) = RCLike.ofReal ∘ RCLike.re := by
  sorry

lemma RCLike.ofReal_comp_im (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.im z : K)) = RCLike.ofReal ∘ RCLike.im := by
  sorry

lemma RCLike.re_prod {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (∏ i in s, f i) =
      (∑ i in s, RCLike.re (f i)) - (∑ i in s, RCLike.im (f i)) := by
  sorry

lemma RCLike.im_prod {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.im (∏ i in s, f i) =
      (∑ i in s, RCLike.im (f i)) + (∑ i in s, RCLike.re (f i)) := by
  sorry

lemma RCLike.re_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (∑ i in s, f i) = ∑ i in s, RCLike.re (f i) := by
  sorry

lemma RCLike.im_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.im (∑ i in s, f i) = ∑ i in s, RCLike.im (f i) := by
  sorry

lemma RCLike.re_finsupp_sum {K : Type*} [RCLike K]
    {ι : Type*} {M : Type*} [Zero M] (f : ι →₀ M) (g : ι → M → K) :
    RCLike.re (f.sum fun a b => g a b) =
      f.sum fun a b => RCLike.re (g a b) := by
  sorry

lemma RCLike.im_finsupp_sum {K : Type*} [RCLike K]
    {ι : Type*} {M : Type*} [Zero M] (f : ι →₀ M) (g : ι → M → K) :
    RCLike.im (f.sum fun a b => g a b) =
      f.sum fun a b => RCLike.im (g a b) := by
  sorry
