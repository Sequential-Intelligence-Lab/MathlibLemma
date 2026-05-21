import Mathlib

lemma inner_sub_left' {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y z : E) :
    ⟪x - y, z⟫_𝕜 = ⟪x, z⟫_𝕜 - ⟪y, z⟫_𝕜 := by
  sorry

lemma inner_sub_right' {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y z : E) :
    ⟪x, y - z⟫_𝕜 = ⟪x, y⟫_𝕜 - ⟪x, z⟫_𝕜 := by
  sorry

lemma inner_smul_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) (r : ℝ) :
    ⟪r • x, y⟫_ℝ = r * ⟪x, y⟫_ℝ := by
  sorry

lemma inner_smul_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) (r : ℝ) :
    ⟪x, r • y⟫_ℝ = r * ⟪x, y⟫_ℝ := by
  sorry

lemma inner_add_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x + y, z⟫_ℝ = ⟪x, z⟫_ℝ + ⟪y, z⟫_ℝ := by
  sorry

lemma inner_add_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x, y + z⟫_ℝ = ⟪x, y⟫_ℝ + ⟪x, z⟫_ℝ := by
  sorry

lemma inner_sub_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x - y, z⟫_ℝ = ⟪x, z⟫_ℝ - ⟪y, z⟫_ℝ := by
  sorry

lemma inner_sub_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x, y - z⟫_ℝ = ⟪x, y⟫_ℝ - ⟪x, z⟫_ℝ := by
  sorry

lemma inner_self_nonneg_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x : E) :
    0 ≤ ⟪x, x⟫_ℝ := by
  sorry

lemma inner_self_eq_norm_sq_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x : E) :
    ⟪x, x⟫_ℝ = ‖x‖ ^ 2 := by
  sorry

lemma real_inner_self_eq_zero {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} :
    ⟪x, x⟫_ℝ = 0 ↔ x = 0 := by
  sorry

lemma real_inner_self_ne_zero {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} :
    ⟪x, x⟫_ℝ ≠ 0 ↔ x ≠ 0 := by
  sorry

lemma inner_eq_zero_iff_norm_add_sq_eq {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ⟪x, y⟫_𝕜 = 0 ↔ ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2 := by
  sorry

lemma real_inner_eq_zero_iff_norm_add_sq_eq {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x, y⟫_ℝ = 0 ↔ ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2 := by
  sorry

lemma inner_zero_left_iff {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x : E} :
    (∀ y, ⟪x, y⟫_𝕜 = 0) ↔ x = 0 := by
  sorry

lemma inner_zero_right_iff {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x : E} :
    (∀ y, ⟪y, x⟫_𝕜 = 0) ↔ x = 0 := by
  sorry

lemma real_inner_zero_left_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] {x : E} :
    (∀ y, ⟪x, y⟫_ℝ = 0) ↔ x = 0 := by
  sorry

lemma real_inner_zero_right_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] {x : E} :
    (∀ y, ⟪y, x⟫_ℝ = 0) ↔ x = 0 := by
  sorry

lemma inner_eq_left_iff_forall_inner_sub_eq_zero {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} :
    x = y ↔ ∀ z, ⟪x - y, z⟫_𝕜 = 0 := by
  sorry

lemma real_inner_eq_left_iff_forall_inner_sub_eq_zero {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} :
    x = y ↔ ∀ z, ⟪x - y, z⟫_ℝ = 0 := by
  sorry

lemma inner_map_isometry {𝕜 E F : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [SeminormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (f : E →ₗᵢ[𝕜] F) (x y : E) :
    ⟪f x, f y⟫_𝕜 = ⟪x, y⟫_𝕜 := by
  sorry

lemma real_inner_map_isometry {E F : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    [SeminormedAddCommGroup F] [InnerProductSpace ℝ F]
    (f : E →ₗᵢ[ℝ] F) (x y : E) :
    ⟪f x, f y⟫_ℝ = ⟪x, y⟫_ℝ := by
  sorry

lemma inner_mul_self_le_inner_self_mul_inner_self {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ‖⟪x, y⟫_𝕜‖ ^ 2 ≤ (re ⟪x, x⟫_𝕜) * (re ⟪y, y⟫_𝕜) := by
  sorry

lemma real_inner_mul_self_le_inner_self_mul_inner_self {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x, y⟫_ℝ ^ 2 ≤ ⟪x, x⟫_ℝ * ⟪y, y⟫_ℝ := by
  sorry

lemma inner_nonpos_of_norm_add_le {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : ‖x + y‖ ≤ max ‖x‖ ‖y‖) :
    re ⟪x, y⟫_𝕜 ≤ 0 := by
  sorry

lemma real_inner_nonpos_of_norm_add_le {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : ‖x + y‖ ≤ max ‖x‖ ‖y‖) :
    ⟪x, y⟫_ℝ ≤ 0 := by
  sorry

lemma inner_eq_zero_of_orthogonal_family_sum {𝕜 E ι : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (v : ι → E) (s : Finset ι)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_𝕜 = 0))
    (x : E) :
    ⟪∑ i in s, v i, x⟫_𝕜 = ∑ i in s, ⟪v i, x⟫_𝕜 := by
  sorry

lemma real_inner_eq_zero_of_orthogonal_family_sum {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v : ι → E) (s : Finset ι)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_ℝ = 0))
    (x : E) :
    ⟪∑ i in s, v i, x⟫_ℝ = ∑ i in s, ⟪v i, x⟫_ℝ := by
  sorry

lemma inner_mul_inner_self_eq_norm_mul_norm_iff {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x y : E} :
    ‖⟪x, y⟫_𝕜‖ = ‖x‖ * ‖y‖ ↔
      (x = 0 ∨ ∃ r : 𝕜, r ≠ 0 ∧ y = r • x) := by
  sorry

lemma real_inner_mul_inner_self_eq_norm_mul_norm_iff {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] {x y : E} :
    |⟪x, y⟫_ℝ| = ‖x‖ * ‖y‖ ↔
      (x = 0 ∨ ∃ r : ℝ, r ≠ 0 ∧ y = r • x) := by
  sorry

lemma inner_self_eq_zero_of_isometry_map_eq_zero {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [InnerProductSpace 𝕜 E] [InnerProductSpace 𝕜 F]
    (f : E →ₗᵢ[𝕜] F) {x : E} (hx : f x = 0) :
    ⟪x, x⟫_𝕜 = 0 := by
  sorry

lemma real_inner_self_eq_zero_of_isometry_map_eq_zero {E F : Type*}
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [InnerProductSpace ℝ E] [InnerProductSpace ℝ F]
    (f : E →ₗᵢ[ℝ] F) {x : E} (hx : f x = 0) :
    ⟪x, x⟫_ℝ = 0 := by
  sorry

lemma inner_eq_zero_of_orthogonal_sum_left {𝕜 E ι : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_𝕜 = 0))
    (hx : ∀ i ∈ s, ⟪x, v i⟫_𝕜 = 0) :
    ⟪x, ∑ i in s, v i⟫_𝕜 = 0 := by
  sorry

lemma real_inner_eq_zero_of_orthogonal_sum_left {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_ℝ = 0))
    (hx : ∀ i ∈ s, ⟪x, v i⟫_ℝ = 0) :
    ⟪x, ∑ i in s, v i⟫_ℝ = 0 := by
  sorry

lemma inner_eq_zero_of_orthogonal_sum_right {𝕜 E ι : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_𝕜 = 0))
    (hx : ∀ i ∈ s, ⟪v i, x⟫_𝕜 = 0) :
    ⟪∑ i in s, v i, x⟫_𝕜 = 0 := by
  sorry

lemma real_inner_eq_zero_of_orthogonal_sum_right {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_ℝ = 0))
    (hx : ∀ i ∈ s, ⟪v i, x⟫_ℝ = 0) :
    ⟪∑ i in s, v i, x⟫_ℝ = 0 := by
  sorry

lemma inner_smul_smul_left {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) (a b : 𝕜) :
    ⟪a • x, b • y⟫_𝕜 = a† * b * ⟪x, y⟫_𝕜 := by
  sorry

lemma real_inner_smul_smul_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) (a b : ℝ) :
    ⟪a • x, b • y⟫_ℝ = a * b * ⟪x, y⟫_ℝ := by
  sorry

lemma inner_add_add_left {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y z w : E) :
    ⟪x + y, z + w⟫_𝕜 =
      ⟪x, z⟫_𝕜 + ⟪x, w⟫_𝕜 + ⟪y, z⟫_𝕜 + ⟪y, w⟫_𝕜 := by
  sorry

lemma real_inner_add_add_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z w : E) :
    ⟪x + y, z + w⟫_ℝ =
      ⟪x, z⟫_ℝ + ⟪x, w⟫_ℝ + ⟪y, z⟫_ℝ + ⟪y, w⟫_ℝ := by
  sorry

lemma inner_sub_sub_left {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y z w : E) :
    ⟪x - y, z - w⟫_𝕜 =
      ⟪x, z⟫_𝕜 - ⟪x, w⟫_𝕜 - ⟪y, z⟫_𝕜 + ⟪y, w⟫_𝕜 := by
  sorry

lemma real_inner_sub_sub_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z w : E) :
    ⟪x - y, z - w⟫_ℝ =
      ⟪x, z⟫_ℝ - ⟪x, w⟫_ℝ - ⟪y, z⟫_ℝ + ⟪y, w⟫_ℝ := by
  sorry

lemma norm_sq_eq_inner_self_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x : E) :
    ‖x‖ ^ 2 = ⟪x, x⟫_ℝ := by
  sorry

lemma norm_sq_eq_inner_self_complex {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E] (x : E) :
    (‖x‖ : ℂ) ^ 2 = ⟪x, x⟫_ℂ := by
  sorry

lemma inner_add_left_cancel {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z : E} :
    ⟪x + y, z⟫_𝕜 = ⟪x + z, z⟫_𝕜 → ⟪y, z⟫_𝕜 = ⟪z, z⟫_𝕜 := by
  sorry

lemma inner_add_right_cancel {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z : E} :
    ⟪x, y + z⟫_𝕜 = ⟪x, y + x⟫_𝕜 → ⟪x, z⟫_𝕜 = ⟪x, x⟫_𝕜 := by
  sorry

lemma real_inner_add_left_cancel {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z : E} :
    ⟪x + y, z⟫_ℝ = ⟪x + z, z⟫_ℝ → ⟪y, z⟫_ℝ = ⟪z, z⟫_ℝ := by
  sorry

lemma real_inner_add_right_cancel {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z : E} :
    ⟪x, y + z⟫_ℝ = ⟪x, y + x⟫_ℝ → ⟪x, z⟫_ℝ = ⟪x, x⟫_ℝ := by
  sorry

lemma inner_real_im_eq_zero_of_self {E : Type*} [InnerProductSpace ℂ E]
    [SeminormedAddCommGroup E] (x : E) :
    (Complex.im ⟪x, x⟫_ℂ) = 0 := by
  sorry

lemma inner_eq_iff_norm_sq_eq {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x y : E} :
    ⟪x, y⟫_𝕜 = ⟪x, x⟫_𝕜 ↔
      ‖y - x‖ ^ 2 = 0 := by
  sorry

lemma real_inner_eq_iff_norm_sq_eq {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] {x y : E} :
    ⟪x, y⟫_ℝ = ⟪x, x⟫_ℝ ↔
      ‖y - x‖ ^ 2 = 0 := by
  sorry

lemma inner_neg_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    ⟪-x, y⟫_ℝ = -⟪x, y⟫_ℝ := by
  sorry

lemma inner_neg_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    ⟪x, -y⟫_ℝ = -⟪x, y⟫_ℝ := by
  sorry

lemma inner_neg_neg_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    ⟪-x, -y⟫_ℝ = ⟪x, y⟫_ℝ := by
  sorry

lemma norm_inner_le_norm_sq_left {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] (x y : E) :
    ‖⟪x, y⟫_𝕜‖ ≤ ‖x‖ ^ 2 := by
  sorry

lemma norm_inner_le_norm_sq_right {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] (x y : E) :
    ‖⟪x, y⟫_𝕜‖ ≤ ‖y‖ ^ 2 := by
  sorry

lemma real_inner_le_norm_sq_left {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    |⟪x, y⟫_ℝ| ≤ ‖x‖ ^ 2 := by
  sorry

lemma real_inner_le_norm_sq_right {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    |⟪x, y⟫_ℝ| ≤ ‖y‖ ^ 2 := by
  sorry

lemma inner_le_norm_mul_norm_of_nonneg_real {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : 0 ≤ ⟪x, y⟫_ℝ) :
    ⟪x, y⟫_ℝ ≤ ‖x‖ * ‖y‖ := by
  sorry

lemma inner_le_norm_mul_norm_of_nonneg {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : 0 ≤ re ⟪x, y⟫_𝕜) :
    re ⟪x, y⟫_𝕜 ≤ ‖x‖ * ‖y‖ := by
  sorry

lemma inner_eq_zero_of_norm_add_sq_eq_norm_sq_add_norm_sq {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2) :
    ⟪x, y⟫_𝕜 = 0 := by
  sorry

lemma real_inner_eq_zero_of_norm_add_sq_eq_norm_sq_add_norm_sq {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2) :
    ⟪x, y⟫_ℝ = 0 := by
  sorry

lemma norm_sq_eq_real_inner_self {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x : E) :
    ‖x‖ ^ 2 = ⟪x, x⟫_ℝ := by
  sorry

lemma inner_eq_zero_of_norm_add_eq_norm_sub {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : ‖x + y‖ = ‖x - y‖) :
    re ⟪x, y⟫_𝕜 = 0 := by
  sorry

lemma real_inner_eq_zero_of_norm_add_eq_norm_sub {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : ‖x + y‖ = ‖x - y‖) :
    ⟪x, y⟫_ℝ = 0 := by
  sorry

lemma inner_mul_inner_self_eq_zero_iff {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} :
    ⟪x, y⟫_𝕜 * ⟪y, x⟫_𝕜 = 0 ↔ ⟪x, y⟫_𝕜 = 0 := by
  sorry

lemma real_inner_mul_self_eq_zero_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} :
    ⟪x, y⟫_ℝ * ⟪x, y⟫_ℝ = 0 ↔ ⟪x, y⟫_ℝ = 0 := by
  sorry

lemma inner_real_part_eq_real_inner {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E]
    (x y : E) :
    (Complex.re ⟪x, y⟫_ℂ) = ⟪x, y⟫_ℝ := by
  sorry

lemma inner_imaginary_part_eq_real_inner_I_smul {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E]
    (x y : E) :
    (Complex.im ⟪x, y⟫_ℂ) =
      -⟪x, (Complex.I : ℂ) • y⟫_ℝ := by
  sorry

lemma norm_inner_eq_sqrt_real_inner_self {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ‖⟪x, y⟫_ℝ‖ = √(⟪x, y⟫_ℝ ^ 2) := by
  sorry

lemma norm_inner_eq_sqrt_real_inner_self_complex {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E]
    (x y : E) :
    ‖⟪x, y⟫_ℂ‖ = √((re ⟪x, y⟫_ℂ) ^ 2 + (im ⟪x, y⟫_ℂ) ^ 2) := by
  sorry

lemma inner_sub_self_left {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ⟪x - y, x⟫_𝕜 = ⟪x, x⟫_𝕜 - ⟪y, x⟫_𝕜 := by
  sorry

lemma inner_sub_self_right {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ⟪x, x - y⟫_𝕜 = ⟪x, x⟫_𝕜 - ⟪x, y⟫_𝕜 := by
  sorry

lemma real_inner_sub_self_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x - y, x⟫_ℝ = ⟪x, x⟫_ℝ - ⟪y, x⟫_ℝ := by
  sorry

lemma real_inner_sub_self_right {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x, x - y⟫_ℝ = ⟪x, x⟫_ℝ - ⟪x, y⟫_ℝ := by
  sorry

lemma norm_sq_add_norm_sq_eq_2_real_inner_self_add_sub {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ‖x‖ ^ 2 + ‖y‖ ^ 2 =
      1 / 2 * (‖x + y‖ ^ 2 + ‖x - y‖ ^ 2) := by
  sorry

lemma inner_add_left_iff {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z w : E} :
    ⟪x + y, z⟫_𝕜 = ⟪x + w, z⟫_𝕜 ↔ ⟪y, z⟫_𝕜 = ⟪w, z⟫_𝕜 := by
  sorry

lemma inner_add_right_iff {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z w : E} :
    ⟪x, y + z⟫_𝕜 = ⟪x, y + w⟫_𝕜 ↔ ⟪x, z⟫_𝕜 = ⟪x, w⟫_𝕜 := by
  sorry

lemma real_inner_add_left_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z w : E} :
    ⟪x + y, z⟫_ℝ = ⟪x + w, z⟫_ℝ ↔ ⟪y, z⟫_ℝ = ⟪w, z⟫_ℝ := by
  sorry

lemma real_inner_add_right_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z w : E} :
    ⟪x, y + z⟫_ℝ = ⟪x, y + w⟫_ℝ ↔ ⟪x, z⟫_ℝ = ⟪x, w⟫_ℝ := by
  sorry

lemma inner_smul_left_injective {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x : E} (hx : x ≠ 0) :
    Function.Injective fun r : 𝕜 => ⟪r • x, x⟫_𝕜 := by
  sorry

lemma real_inner_smul_left_injective {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} (hx : x ≠ 0) :
    Function.Injective fun r : ℝ => ⟪r • x, x⟫_ℝ := by
  sorry

lemma inner_right_invertible_of_orthogonal_family {𝕜 E ι : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [Fintype ι] [DecidableEq ι]
    (v : ι → E) (hv : ∀ i j, i ≠ j → ⟪v i, v j⟫_𝕜 = 0)
    (hvnz : ∀ i, v i ≠ 0) :
    Function.Injective fun x : ι → 𝕜 =>
      ∑ i, x i • v i := by
  sorry

lemma real_inner_right_invertible_of_orthogonal_family {E ι : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [Fintype ι] [DecidableEq ι]
    (v : ι → E) (hv : ∀ i j, i ≠ j → ⟪v i, v j⟫_ℝ = 0)
    (hvnz : ∀ i, v i ≠ 0) :
    Function.Injective fun x : ι → ℝ =>
      ∑ i, x i • v i := by
  sorry

lemma inner_add_left_real' {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x + y, z⟫_ℝ = ⟪x, z⟫_ℝ + ⟪y, z⟫_ℝ := by
  sorry

lemma inner_add_right_real' {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x, y + z⟫_ℝ = ⟪x, y⟫_ℝ + ⟪x, z⟫_ℝ := by
  sorry

lemma inner_sum_left {𝕜 E ι : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪∑ i in s, f i, x⟫_𝕜 =
      ∑ i in s, ⟪f i, x⟫_𝕜 := by
  sorry

lemma real_inner_sum_left {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪∑ i in s, f i, x⟫_ℝ =
      ∑ i in s, ⟪f i, x⟫_ℝ := by
  sorry

lemma inner_sum_right {𝕜 E ι : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪x, ∑ i in s, f i⟫_𝕜 =
      ∑ i in s, ⟪x, f i⟫_𝕜 := by
  sorry

lemma real_inner_sum_right {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪x, ∑ i in s, f i⟫_ℝ =
      ∑ i in s, ⟪x, f i⟫_ℝ := by
  sorry

lemma inner_left_strictMono_of_unit {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x : E} (hx : ‖x‖ = 1) :
    StrictMono fun y : E => re ⟪x, y⟫_𝕜 := by
  sorry

lemma real_inner_left_strictMono_of_unit {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} (hx : ‖x‖ = 1) :
    StrictMono fun y : E => ⟪x, y⟫_ℝ := by
  sorry

lemma inner_sub_eq_add_inner_sub_inner {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y z : E) :
    ⟪x - y, z⟫_𝕜 =
      ⟪x, z⟫_𝕜 - ⟪y, z⟫_𝕜 := by
  sorry

lemma real_inner_sub_eq_add_inner_sub_inner {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x - y, z⟫_ℝ =
      ⟪x, z⟫_ℝ - ⟪y, z⟫_ℝ := by
  sorry
