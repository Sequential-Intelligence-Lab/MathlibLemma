import Mathlib

lemma CFC.log_add_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : a * b = b * a)
  (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hb_spec : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry

lemma CFC.log_mul_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (h : a * b = b * a)
  (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hb_spec : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry

lemma CFC.log_inv
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [GroupWithZero A]
  {a : A} (ha : IsSelfAdjoint a) (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log a⁻¹ = - CFC.log a := by
  sorry

lemma CFC.log_star
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  CFC.log (star a) = star (CFC.log a) := by
  sorry

lemma CFC.log_conj_selfAdjoint
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {u a : A} (hu : IsUnit u) (ha : IsSelfAdjoint a) :
  CFC.log (u * a * (↑(hu.unit)⁻¹)) =
    u * CFC.log a * (↑(hu.unit)⁻¹) := by
  sorry

lemma CFC.log_conj
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NormedRing B] [StarRing B]
  {a : A} {u : A} (hu : IsUnit u) :
  CFC.log (u * a * ↑(hu.unit)⁻¹) =
    u * CFC.log a * ↑(hu.unit)⁻¹ := by
  sorry

lemma CFC.log_pow_int
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℤ) (ha : IsSelfAdjoint a)
  (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log (a ^ n) = (n : ℝ) • CFC.log a := by
  sorry

lemma CFC.log_zpow
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℤ) (ha : IsSelfAdjoint a)
  (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log (a ^ n) = (n : ℝ) • CFC.log a := by
  sorry

lemma CFC.log_smul_real'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {r : ℝ} (a : A) (hr : 0 < r)
  (ha_spec : ∀ x ∈ spectrum ℝ a, 0 < x) :
  CFC.log (r • a) = algebraMap ℝ A (Real.log r) + CFC.log a := by
  sorry

lemma CFC.log_neg_real_smul
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {r : ℝ} (a : A) (hr : r < 0)
  (ha_spec : ∀ x ∈ spectrum ℝ a, 0 < x) :
  CFC.log (r • a) =
    algebraMap ℝ A (Real.log |r|) + CFC.log (-a) := by
  sorry

lemma CFC.log_isSelfAdjoint_smul
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {r : ℝ} {a : A} (ha : IsSelfAdjoint a) :
  IsSelfAdjoint (CFC.log (r • a)) := by
  sorry

lemma CFC.log_isSelfAdjoint_of_isSelfAdjoint
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsSelfAdjoint (CFC.log a) := by
  sorry

lemma CFC.log_commute_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (h : a * b = b * a) :
  CFC.log a * CFC.log b = CFC.log b * CFC.log a := by
  sorry

lemma CFC.exp_commute_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [RCLike 𝕜] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : a * b = b * a) :
  exp 𝕜 a * exp 𝕜 b = exp 𝕜 b * exp 𝕜 a := by
  sorry

lemma CFC.exp_add_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [RCLike 𝕜] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : a * b = b * a) :
  exp 𝕜 (a + b) = exp 𝕜 a * exp 𝕜 b := by
  sorry

lemma CFC.exp_add_of_commute' {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : a * b = b * a) :
  exp 𝕜 (a + b) = exp 𝕜 b * exp 𝕜 a := by
  sorry

lemma CFC.exp_zero_𝕜
  {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)] :
  exp 𝕜 (0 : A) = 1 := by
  sorry

lemma CFC.exp_neg
  {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  exp 𝕜 (-a) = (exp 𝕜 a)⁻¹ := by
  sorry

lemma CFC.exp_star
  {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  exp 𝕜 (star a) = star (exp 𝕜 a) := by
  sorry

lemma CFC.exp_isSelfAdjoint_of_isSelfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsSelfAdjoint (exp ℝ a) := by
  sorry

lemma CFC.exp_isUnit_of_isSelfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsUnit (exp ℝ a) := by
  sorry

lemma CFC.exp_pos_of_isSelfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  0 < exp ℝ a := by
  sorry

lemma CFC.exp_le_exp_of_le_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (h : a ≤ b) :
  exp ℝ a ≤ exp ℝ b := by
  sorry

lemma CFC.log_monotone_on_positive
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsStrictlyPositive a) (hb : IsStrictlyPositive b)
  (h : a ≤ b) :
  CFC.log a ≤ CFC.log b := by
  sorry

lemma CFC.log_strictMono_on_positive
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsStrictlyPositive a) (hb : IsStrictlyPositive b)
  (h : a < b) :
  CFC.log a < CFC.log b := by
  sorry

lemma CFC.log_involutive_on_positive
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) :
  CFC.log (exp ℝ (CFC.log a)) = CFC.log a := by
  sorry

lemma CFC.exp_log_exp_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsStrictlyPositive (exp ℝ a)) :
  exp ℝ (CFC.log (exp ℝ a)) = exp ℝ a := by
  sorry

lemma CFC.log_injective_on_positive
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsStrictlyPositive a) (hb : IsStrictlyPositive b)
  (h : CFC.log a = CFC.log b) :
  a = b := by
  sorry

lemma CFC.exp_injective_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} :
  exp ℝ a = exp ℝ b → a = b := by
  sorry

lemma CFC.log_map_algebraMap_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  CFC.log (algebraMap ℝ A r) = algebraMap ℝ A (Real.log r) := by
  sorry

lemma CFC.log_mul_selfAdjoint_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : a * b = b * a)
  (hz : ∀ x ∈ spectrum ℝ (a * b), x ≠ 0) :
  CFC.log (a * b) = CFC.log (b * a) := by
  sorry

lemma CFC.log_mul_selfAdjoint_pow_two
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ (a ^ 2), x ≠ 0) :
  CFC.log (a ^ 2) = 2 • CFC.log a := by
  sorry

lemma CFC.log_mul_selfAdjoint_pow_nat
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (n : ℕ) (a : A) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ (a ^ n), x ≠ 0) :
  CFC.log (a ^ n) = (n : ℝ) • CFC.log a := by
  sorry

lemma CFC.log_pow_two_eq_two_smul_log
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (hz : ∀ x ∈ spectrum ℝ (a ^ 2), x ≠ 0) :
  CFC.log (a ^ 2) = (2 : ℝ) • CFC.log a := by
  sorry

lemma CFC.log_sq_eq_two_smul_log
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (hz : ∀ x ∈ spectrum ℝ (a ^ 2), x ≠ 0) :
  CFC.log (a * a) = (2 : ℝ) • CFC.log a := by
  sorry

lemma CFC.log_pow_nat_smul
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℕ) (hz : ∀ x ∈ spectrum ℝ (a ^ n), x ≠ 0) :
  CFC.log (a ^ n) = n • CFC.log a := by
  sorry

lemma CFC.log_mul_comm_selfAdjoint
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a b : A) (hcomm : a * b = b * a)
  (hza : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hzb : ∀ x ∈ spectrum ℝ b, x ≠ 0)
  (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry

lemma CFC.log_eq_zero_iff_eq_one_real
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ a, 0 < x) :
  CFC.log a = 0 ↔ a = 1 := by
  sorry

lemma CFC.log_one_real'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] :
  CFC.log (1 : A) = 0 := by
  sorry

lemma CFC.log_zero_real'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] :
  CFC.log (0 : A) = 0 := by
  sorry

lemma CFC.log_nonneg_of_ge_one_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) (h1 : 1 ≤ a) :
  0 ≤ CFC.log a := by
  sorry

lemma CFC.log_nonpos_of_le_one_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) (h1 : a ≤ 1) :
  CFC.log a ≤ 0 := by
  sorry

lemma CFC.log_mul_le_add_log_add_log_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsStrictlyPositive a) (hb : IsStrictlyPositive b)
  (hcomm : a * b = b * a) :
  CFC.log (a * b) ≤ CFC.log a + CFC.log b := by
  sorry

lemma CFC.log_mul_ge_add_log_add_log_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsStrictlyPositive a) (hb : IsStrictlyPositive b)
  (hcomm : a * b = b * a) :
  CFC.log (a * b) ≥ CFC.log a + CFC.log b := by
  sorry

lemma CFC.exp_add_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a b : A) (hcomm : a * b = b * a) :
  exp ℝ (a + b) = exp ℝ a * exp ℝ b := by
  sorry

lemma CFC.exp_nsmul_real
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℕ) :
  exp ℝ (n • a) = (exp ℝ a) ^ n := by
  sorry

lemma CFC.exp_zsmul_real
  {A : Type*} [NormedRing A] [StarRing A]
  [GroupWithZero A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℤ) :
  exp ℝ (n • a) = (exp ℝ a) ^ n := by
  sorry

lemma CFC.exp_real_algebraMap
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  exp ℝ (algebraMap ℝ A r) = algebraMap ℝ A (Real.exp r) := by
  sorry

lemma CFC.exp_real_algebraMap_subsingleton
  {A : Type*} [NormedRing A] [Subsingleton A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  exp ℝ (algebraMap ℝ A r) = 0 := by
  sorry

lemma CFC.exp_real_commute_algebraMap
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (r : ℝ) :
  exp ℝ (a + algebraMap ℝ A r) = exp ℝ a * algebraMap ℝ A (Real.exp r) := by
  sorry

lemma CFC.log_real_commute_algebraMap
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (r : ℝ)
  (ha : IsStrictlyPositive a) (hr : 0 < r) :
  CFC.log (a * algebraMap ℝ A r) =
    CFC.log a + algebraMap ℝ A (Real.log r) := by
  sorry

lemma CFC.log_comp_hom_spectrum
  {A B : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NormedRing B] [StarRing B] [NormedAlgebra ℝ B]
  (φ : A →⋆ₐ[ℝ] B) (a : A) :
  φ (CFC.log a) = CFC.log (φ a) := by
  sorry

lemma CFC.exp_comp_hom_spectrum
  {A B : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [NormedRing B] [StarRing B] [NormedAlgebra 𝕜 B] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  [ContinuousFunctionalCalculus 𝕜 B (fun _ => True)]
  (φ : A →⋆ₐ[𝕜] B) (a : A) :
  φ (exp 𝕜 a) = exp 𝕜 (φ a) := by
  sorry

lemma CFC.log_norm_bound
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  ‖CFC.log a‖ ≤ Real.log (1 + ‖a‖) := by
  sorry

lemma CFC.exp_norm_bound
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  ‖exp 𝕜 a‖ ≤ Real.exp ‖a‖ := by
  sorry

lemma CFC.log_continuous_at
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [TopologicalSpace A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  ContinuousAt CFC.log a := by
  sorry

lemma CFC.exp_continuous_at
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [TopologicalSpace A] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  ContinuousAt (fun x : A => exp 𝕜 x) a := by
  sorry

lemma CFC.log_uniformContinuous_on
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [TopologicalSpace A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {s : Set A} :
  UniformContinuousOn CFC.log s := by
  sorry

lemma CFC.exp_uniformContinuous_on
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [TopologicalSpace A] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {s : Set A} :
  UniformContinuousOn (fun x : A => exp 𝕜 x) s := by
  sorry

lemma CFC.log_map_Cstar_subalgebra
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [CstarRing A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (S : CstarSubalgebra A) (a : S) :
  CFC.log (a : A) ∈ S := by
  sorry

lemma CFC.exp_map_Cstar_subalgebra
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [CstarRing A] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (S : CstarSubalgebra A) (a : S) :
  exp 𝕜 (a : A) ∈ S := by
  sorry

lemma CFC.log_matrix
  {n : Type*} [Fintype n] [DecidableEq n]
  (A : Matrix n n ℝ) :
  CFC.log A = CFC.log A := by
  sorry

lemma CFC.exp_matrix
  {n : Type*} [Fintype n] [DecidableEq n]
  (A : Matrix n n ℝ) :
  exp ℝ A = exp ℝ A := by
  sorry

lemma CFC.log_mul_selfAdjoint_of_commute'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : Commute a b)
  (hz : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hz' : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry

lemma CFC.exp_add_commute'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : Commute a b) :
  exp 𝕜 (a + b) = exp 𝕜 a * exp 𝕜 b := by
  sorry

lemma CFC.exp_series_eq_cfc_exp
  {𝕜 : Type*} [RCLike 𝕜]
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra 𝕜 A] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  exp 𝕜 a = cfc (exp 𝕜) a := by
  sorry

lemma CFC.log_spectrum_subset_real
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  spectrum ℝ (CFC.log a) ⊆ Real.log '' spectrum ℝ a := by
  sorry

lemma CFC.exp_spectrum_subset_real
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  spectrum ℝ (exp ℝ a) ⊆ Real.exp '' spectrum ℝ a := by
  sorry

lemma CFC.exp_spectrum_subset_complex
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℂ A] [ContinuousFunctionalCalculus ℂ A (fun _ => True)]
  (a : A) :
  spectrum ℂ (exp ℂ a) ⊆ Complex.exp '' spectrum ℂ a := by
  sorry

lemma CFC.log_spectrum_subset_complex
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℂ A] [ContinuousFunctionalCalculus ℂ A (fun _ => True)]
  (a : A) :
  spectrum ℂ (CFC.log a) ⊆ Complex.log '' spectrum ℂ a := by
  sorry

lemma CFC.real_exp_eq_normedSpace_exp'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  cfc Real.exp a = exp ℝ a := by
  sorry

lemma CFC.complex_exp_eq_normedSpace_exp'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℂ A]
  [ContinuousFunctionalCalculus ℂ A (fun _ => True)]
  (a : A) :
  cfc Complex.exp a = exp ℂ a := by
  sorry

lemma CFC.log_exp_selfAdjoint_real'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsSelfAdjoint a) :
  CFC.log (exp ℝ a) = a := by
  sorry

lemma CFC.exp_log_selfAdjoint_real'
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsStrictlyPositive a) :
  exp ℝ (CFC.log a) = a := by
  sorry

lemma CFC.log_isSelfAdjoint'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  IsSelfAdjoint (CFC.log a) := by
  sorry

lemma CFC.exp_nonneg_real'
  {A : Type*} [NormedRing A] [StarRing A]
  [Algebra ℝ A] [PartialOrder A] [StarOrderedRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  0 ≤ exp ℝ a := by
  sorry

lemma CFC.exp_strictlyPositive_real
  {A : Type*} [NormedRing A] [StarRing A]
  [PartialOrder A] [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsStrictlyPositive (exp ℝ a) := by
  sorry

lemma CFC.log_strictlyPositive_real
  {A : Type*} [NormedRing A] [StarRing A]
  [PartialOrder A] [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) :
  IsSelfAdjoint (CFC.log a) := by
  sorry

lemma CFC.log_inv_selfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A]
  [GroupWithZero A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log a⁻¹ = -CFC.log a := by
  sorry

lemma CFC.log_div_selfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A]
  [DivisionRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : a * b = b * a)
  (hza : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hzb : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a / b) = CFC.log a - CFC.log b := by
  sorry

lemma CFC.log_inv_natCast_smul
  {A : Type*} [NormedRing A] [StarRing A]
  [GroupWithZero A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℕ) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log (a ^ n)⁻¹ = -(n : ℝ) • CFC.log a := by
  sorry

lemma CFC.log_inv_zpow
  {A : Type*} [NormedRing A] [StarRing A]
  [GroupWithZero A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℤ) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log (a ^ (-n)) = -(n : ℝ) • CFC.log a := by
  sorry

lemma CFC.exp_isUnit_𝕜
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  IsUnit (exp 𝕜 a) := by
  sorry

lemma CFC.log_isSelfAdjoint_hMul
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : Commute a b)
  (hza : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hzb : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry

lemma CFC.log_map_starAlgHom_real
  {A B : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [NormedRing B] [StarRing B] [NormedAlgebra ℝ B]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [ContinuousFunctionalCalculus ℝ B IsSelfAdjoint]
  (φ : A →⋆ₐ[ℝ] B) (a : A) :
  φ (CFC.log a) = CFC.log (φ a) := by
  sorry

lemma CFC.exp_map_starAlgHom_𝕜
  {A B : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [NormedRing B] [StarRing B] [NormedAlgebra 𝕜 B] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  [ContinuousFunctionalCalculus 𝕜 B (fun _ => True)]
  (φ : A →⋆ₐ[𝕜] B) (a : A) :
  φ (exp 𝕜 a) = exp 𝕜 (φ a) := by
  sorry
