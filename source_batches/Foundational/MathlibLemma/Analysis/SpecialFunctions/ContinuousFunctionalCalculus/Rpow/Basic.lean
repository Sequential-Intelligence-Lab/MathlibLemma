import Mathlib

lemma NNReal.nnrpow_zero_right (a : ℝ≥0) : NNReal.nnrpow a 0 = 1 := by
  sorry

lemma NNReal.nnrpow_one_right (a : ℝ≥0) : NNReal.nnrpow a 1 = a := by
  sorry

lemma NNReal.nnrpow_zero_left (b : ℝ≥0) (hb : b ≠ 0) : NNReal.nnrpow 0 b = 0 := by
  sorry

lemma NNReal.nnrpow_le_nnrpow_of_le_left {a b c : ℝ≥0} (h : a ≤ b) (hc : 1 ≤ c) :
    NNReal.nnrpow a c ≤ NNReal.nnrpow b c := by
  sorry

lemma NNReal.nnrpow_le_nnrpow_of_le_right {a : ℝ≥0} {b c : ℝ≥0} (h : b ≤ c) (ha : 1 ≤ a) :
    NNReal.nnrpow a b ≤ NNReal.nnrpow a c := by
  sorry

lemma NNReal.nnrpow_monotone_left (c : ℝ≥0) (hc : 1 ≤ c) :
    Monotone fun a : ℝ≥0 => NNReal.nnrpow a c := by
  sorry

lemma NNReal.nnrpow_monotone_right (a : ℝ≥0) (ha : 1 ≤ a) :
    Monotone fun c : ℝ≥0 => NNReal.nnrpow a c := by
  sorry

lemma NNReal.nnrpow_strictMono_right (a : ℝ≥0) (ha : 1 < a) :
    StrictMono fun c : ℝ≥0 => NNReal.nnrpow a c := by
  sorry

lemma NNReal.nnrpow_mul (a : ℝ≥0) (b c : ℝ≥0) :
    NNReal.nnrpow a (b * c) = NNReal.nnrpow (NNReal.nnrpow a b) c := by
  sorry

lemma NNReal.nnrpow_add (a : ℝ≥0) (b c : ℝ≥0) :
    NNReal.nnrpow a (b + c) = NNReal.nnrpow a b * NNReal.nnrpow a c := by
  sorry

lemma NNReal.nnrpow_inv (a b : ℝ≥0) (hb : b ≠ 0) :
    NNReal.nnrpow a b⁻¹ = (NNReal.nnrpow a b)⁻¹ := by
  sorry

lemma NNReal.nnrpow_two (a : ℝ≥0) : NNReal.nnrpow a 2 = a ^ (2 : ℝ) := by
  sorry

lemma NNReal.nnrpow_nnnorm_eq {α} [SeminormedRing α] (a : α) (b : ℝ≥0) :
    ‖a‖₊.nnrpow b = (‖a‖₊ : ℝ≥0) ^ (b : ℝ) := by
  sorry

lemma NNReal.continuousOn_nnrpow (s : Set ℝ≥0) (y : ℝ≥0) :
    ContinuousOn (fun x => NNReal.nnrpow x y) s := by
  sorry

lemma NNReal.nnrpow_le_iff_le_log {a b c : ℝ≥0} (ha : 1 < a) (hc : 0 < c) :
    NNReal.nnrpow a b ≤ c ↔ (b : ℝ) * Real.log a ≤ Real.log c := by
  sorry

lemma NNReal.nnrpow_pos (a b : ℝ≥0) (ha : 0 < a) (hb : 0 < b) :
    0 < NNReal.nnrpow a b := by
  sorry

lemma CFC.continuous_nnrpow_left {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (y : ℝ≥0) : Continuous fun a : A => CFC.nnrpow a y := by
  sorry

lemma CFC.continuous_rpow_left {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
    [StarOrderedRing A] [Algebra ℝ A]
    [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (y : ℝ) : Continuous fun a : A => CFC.rpow a y := by
  sorry

lemma CFC.continuous_rpow_right {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
    [StarOrderedRing A] [Algebra ℝ A]
    [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (a : A) : Continuous fun y : ℝ => CFC.rpow a y := by
  sorry

lemma CFC.continuous_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A] :
    Continuous (CFC.sqrt : A → A) := by
  sorry

lemma CFC.smul_nnrpow {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (c : ℝ) (a : A) (y : ℝ≥0) :
    (c • a) ^ y = c • (a ^ y) := by
  sorry

lemma CFC.smul_rpow {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
    [StarOrderedRing A] [Algebra ℝ A]
    [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (c : ℝ) (a : A) (y : ℝ) :
    (algebraMap ℝ A c * a) ^ y = (algebraMap ℝ A c) ^ y * a ^ y := by
  sorry

lemma CFC.smul_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (c : ℝ) (a : A) :
    CFC.sqrt (c • a) = Real.sqrt (max c 0) • CFC.sqrt a := by
  sorry

lemma CFC.nnrpow_star {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (y : ℝ≥0) :
    star (a ^ y) = (star a) ^ y := by
  sorry

lemma CFC.rpow_star {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (y : ℝ) :
    star (a ^ y) = (star a) ^ y := by
  sorry

lemma CFC.sqrt_star {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) : CFC.sqrt (star a) = star (CFC.sqrt a) := by
  sorry

lemma CFC.nnrpow_le_nnrpow {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a ≤ b) (x : ℝ≥0) :
    a ^ x ≤ b ^ x := by
  sorry

lemma CFC.rpow_le_rpow_of_nonneg_exponent {A} [PartialOrder A] [Ring A] [StarRing A]
  [TopologicalSpace A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} {x : ℝ} (hx : 0 ≤ x) (h : a ≤ b) :
    a ^ x ≤ b ^ x := by
  sorry

lemma CFC.sqrt_le_iff {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (ha : 0 ≤ a := by cfc_tac) (hb : 0 ≤ b := by cfc_tac) :
    CFC.sqrt a ≤ CFC.sqrt b ↔ a ≤ b := by
  sorry

lemma CFC.sq_le_iff_le_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (hb : 0 ≤ b := by cfc_tac) :
    a * a ≤ b ↔ a ≤ CFC.sqrt b := by
  sorry

lemma CFC.sqrt_le {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a ≤ b) :
    CFC.sqrt a ≤ CFC.sqrt b := by
  sorry

lemma CFC.sqrt_mono_increasing {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A] :
    Monotone (CFC.sqrt : A → A) := by
  sorry

lemma CFC.nnrpow_one (A) [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) :
    a ^ (1 : ℝ≥0) = a := by
  sorry

lemma CFC.nnrpow_two_mul {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) :
    a ^ (2 : ℝ≥0) = a * a := by
  sorry

lemma CFC.nnrpow_succ {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (n : ℕ) :
    a ^ (n.succ : ℝ≥0) = a ^ (n : ℝ≥0) * a := by
  sorry

lemma CFC.rpow_add_of_commute {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) (x : ℝ) :
    (a * b) ^ x = a ^ x * b ^ x := by
  sorry

lemma CFC.rpow_mul_commute {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) (x : ℝ) :
    a ^ x * b = b * a ^ x := by
  sorry

lemma CFC.inv_rpow {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : Aˣ) (x : ℝ) :
    (↑a : A) ^ (-x) = (↑(a⁻¹) : A) ^ x := by
  sorry

lemma CFC.rpow_mul_rpow {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : Aˣ) (x y : ℝ) :
    (↑a : A) ^ x * (↑a : A) ^ y = (↑a : A) ^ (x + y) := by
  sorry

lemma CFC.spectrum_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (ha : 0 ≤ a := by cfc_tac) :
    spectrum ℝ≥0 (CFC.sqrt a) = NNReal.sqrt '' spectrum ℝ≥0 a := by
  sorry

lemma CFC.spectrum_nnrpow {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ≥0) (ha : 0 ≤ a := by cfc_tac) :
    spectrum ℝ≥0 (a ^ x) = (fun t : ℝ≥0 => t ^ (x : ℝ)) '' spectrum ℝ≥0 a := by
  sorry

lemma CFC.spectrum_rpow_real {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ) (ha : 0 ≤ a := by cfc_tac) :
    spectrum ℝ≥0 (a ^ x) = (fun t : ℝ≥0 => t ^ x) '' spectrum ℝ≥0 a := by
  sorry

lemma CFC.sqrt_pow_two {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    CFC.sqrt (a * a) = CFC.sqrt (a ^ (2 : ℝ≥0)) := by
  sorry

lemma CFC.sqrt_eq_iff_sq_eq {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (ha : 0 ≤ a := by cfc_tac) (hb : 0 ≤ b := by cfc_tac) :
    CFC.sqrt a = CFC.sqrt b ↔ a = b := by
  sorry

lemma CFC.sqrt_inj {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A] :
    Function.Injective (CFC.sqrt : A → A) := by
  sorry

lemma CFC.nnrpow_inj {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (x : ℝ≥0) (hx : x ≠ 0) :
    Function.Injective fun a : A => a ^ x := by
  sorry

lemma CFC.rpow_inj {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  (x : ℝ) (hx : x ≠ 0) :
    Function.Injective fun a : A => a ^ x := by
  sorry

lemma CFC.sqrt_eq_of_mul_self_eq {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a b : A}
  (hb : 0 ≤ b := by cfc_tac) (h : b * b = a) :
    CFC.sqrt a = b := by
  sorry

lemma CFC.sqrt_eq_self_of_idempotent {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A}
  (ha : 0 ≤ a := by cfc_tac) (hId : a * a = a) :
    CFC.sqrt a = a := by
  sorry

lemma CFC.sqrt_mul_sqrt {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a b : A}
  (ha : 0 ≤ a := by cfc_tac) (hb : 0 ≤ b := by cfc_tac) (hcomm : a * b = b * a) :
    CFC.sqrt (a * b) = CFC.sqrt a * CFC.sqrt b := by
  sorry

lemma CFC.sqrt_inv {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : Aˣ) :
    CFC.sqrt ((↑a : A) ^ (-1 : ℝ)) = (CFC.sqrt (↑a : A)) ^ (-1 : ℝ) := by
  sorry

lemma CFC.sqrt_eq_zero_of_nonpos {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A}
  (ha : a ≤ 0) :
    CFC.sqrt a = 0 := by
  sorry

lemma CFC.nnrpow_zero_of_nonpos {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A} {x : ℝ≥0}
  (ha : a ≤ 0) (hx : x ≠ 0) :
    a ^ x = 0 := by
  sorry

lemma CFC.rpow_zero_of_nonpos {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A} {x : ℝ}
  (ha : a ≤ 0) (hx : x ≠ 0) :
    a ^ x = 0 := by
  sorry

lemma CFC.rpow_bit0 {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ) :
    a ^ (bit0 x) = a ^ x * a ^ x := by
  sorry

lemma CFC.rpow_bit1 {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ) :
    a ^ (bit1 x) = a ^ x * a ^ x * a := by
  sorry

lemma CFC.rpow_two {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    a ^ (2 : ℝ) = a * a := by
  sorry

lemma CFC.rpow_half_sq_sqrt {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    (CFC.sqrt a) ^ (2 : ℝ) = a := by
  sorry

lemma CFC.rpow_neg_two {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : Aˣ) :
    (↑a : A) ^ (-2 : ℝ) = (↑(a⁻¹) : A) * (↑(a⁻¹) : A) := by
  sorry

lemma CFC.rpow_nat {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (n : ℕ) :
    a ^ (n : ℝ) = a ^ n := by
  sorry

lemma CFC.sqrt_nnrpow_real {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) :
    CFC.sqrt a = a ^ (1 / 2 : ℝ) := by
  sorry

lemma CFC.sqrt_pow_nat {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (n : ℕ) :
    CFC.sqrt (a ^ (2 * n)) = a ^ n := by
  sorry

lemma CFC.rpow_mul_rpow_commute {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) (x y : ℝ) :
    (a * b) ^ (x + y) = a ^ x * b ^ x * (a ^ y * b ^ y) := by
  sorry

lemma CFC.sqrt_mul_commute {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) :
    CFC.sqrt a * CFC.sqrt b = CFC.sqrt b * CFC.sqrt a := by
  sorry

lemma CFC.nnrpow_mul_commute {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A]
  [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) (x : ℝ≥0) :
    (a * b) ^ x = a ^ x * b ^ x := by
  sorry

lemma CFC.nnrpow_posPart {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A]
  [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ≥0) :
    (a⁺) ^ x = (a ^ x)⁺ := by
  sorry

lemma CFC.sqrt_posPart {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A]
  [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    CFC.sqrt (a⁺) = (CFC.sqrt a)⁺ := by
  sorry

lemma CFC.rpow_posPart {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ) :
    (a⁺) ^ x = (a ^ x)⁺ := by
  sorry

lemma CFC.sqrt_negPart_eq_zero {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    CFC.sqrt (a⁻) = 0 := by
  sorry

lemma CFC.sqrt_posPart_eq_sqrt {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    CFC.sqrt (a⁺) = CFC.sqrt a := by
  sorry

lemma CFC.sqrt_nnnorm_eq_real_sqrt_norm {A} [SeminormedRing A] [StarRing A] [StarOrderedRing A]
  [NonnegSpectrumClass ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] (a : A) :
    CFC.sqrt (‖a‖₊) = (Real.sqrt ‖a‖) := by
  sorry

lemma CFC.sqrt_le_add_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a b : A}
  (ha : 0 ≤ a := by cfc_tac) (hb : 0 ≤ b := by cfc_tac) :
    CFC.sqrt (a + b) ≤ CFC.sqrt a + CFC.sqrt b := by
  sorry

lemma CFC.sqrt_isSelfAdjoint {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    IsSelfAdjoint (CFC.sqrt a) := by
  sorry

lemma CFC.nnrpow_isSelfAdjoint {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ≥0) (ha : IsSelfAdjoint a) :
    IsSelfAdjoint (a ^ x) := by
  sorry

lemma CFC.rpow_isSelfAdjoint {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ) (ha : IsSelfAdjoint a) :
    IsSelfAdjoint (a ^ x) := by
  sorry

lemma CFC.sqrt_eq_zero_of_spectrum_nonpos {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  {a : A} (h : ∀ x ∈ spectrum ℝ a, x ≤ 0) :
    CFC.sqrt a = 0 := by
  sorry

lemma CFC.sqrt_eq_of_spectrum_eq {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a b : A}
  (h : spectrum ℝ a = spectrum ℝ b) (ha : 0 ≤ a := by cfc_tac) (hb : 0 ≤ b := by cfc_tac) :
    CFC.sqrt a = CFC.sqrt b := by
  sorry
