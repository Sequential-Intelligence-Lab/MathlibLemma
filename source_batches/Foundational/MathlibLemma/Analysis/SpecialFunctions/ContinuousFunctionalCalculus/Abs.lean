import Mathlib

lemma CFC.abs_add (𝕜 A : Type*) {a b : A} : True := by
  sorry

lemma CFC.abs_sub (𝕜 A : Type*) {a b : A} : True := by
  sorry

lemma CFC.abs_mul (𝕜 A : Type*) {a b : A} : True := by
  sorry

lemma CFC.abs_pow_two {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs a ^ (2 : ℕ) = star a * a := by
  sorry

lemma CFC.abs_sq_eq (A) [NonUnitalRing A] [StarRing A] (a : A) :
    (CFC.abs a)^2 = star a * a := by
  sorry

lemma CFC.abs_self_mul_abs_self {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs a * CFC.abs a = star a * a := by
  sorry

lemma CFC.abs_star_mul_self {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (star a * a) = star a * a := by
  sorry

lemma CFC.abs_mul_star_self {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (a * star a) = a * star a := by
  sorry

lemma CFC.abs_star_mul_abs {A} [NonUnitalRing A] [StarRing A] (a : A) :
    star (CFC.abs a) * CFC.abs a = star a * a := by
  sorry

lemma CFC.abs_star_eq_abs {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (star a) = CFC.abs a := by
  sorry

lemma CFC.abs_commute_left {A} [NonUnitalRing A] [StarRing A]
    {a b : A} (h : Commute a b) :
    Commute (CFC.abs a) (CFC.abs b) := by
  sorry

lemma CFC.abs_commute_right {A} [NonUnitalRing A] [StarRing A]
    {a b : A} (h : Commute a b) :
    Commute a (CFC.abs b) := by
  sorry

lemma CFC.abs_commute_self {A} [NonUnitalRing A] [StarRing A]
    (a : A) :
    Commute a (CFC.abs a) := by
  sorry

lemma CFC.abs_nonpos_iff_eq_zero {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    CFC.abs a ≤ 0 ↔ a = 0 := by
  sorry

lemma CFC.abs_le_iff {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a b : A} :
    CFC.abs a ≤ b ↔ -b ≤ a ∧ a ≤ b := by
  sorry

lemma CFC.le_abs_iff {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a b : A} :
    a ≤ CFC.abs b ↔ a ≤ b ∧ a ≤ -b := by
  sorry

lemma CFC.abs_le_abs {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a b : A} :
    CFC.abs a ≤ CFC.abs b → a ≤ b ∧ -b ≤ a := by
  sorry

lemma CFC.abs_pos_iff {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] {a : A} :
    0 < CFC.abs a ↔ a ≠ 0 := by
  sorry

lemma CFC.abs_ne_zero_iff {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    CFC.abs a ≠ 0 ↔ a ≠ 0 := by
  sorry

lemma CFC.abs_ge_self {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    a ≤ CFC.abs a := by
  sorry

lemma CFC.neg_le_abs {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    -a ≤ CFC.abs a := by
  sorry

lemma CFC.abs_eq_self_of_nonneg {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A] [PartialOrder A] [StarOrderedRing A]
    {a : A} (ha : 0 ≤ a) :
    CFC.abs a = a := by
  sorry

lemma CFC.abs_eq_neg_of_nonpos {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A] [PartialOrder A] [StarOrderedRing A]
    {a : A} (ha : a ≤ 0) :
    CFC.abs a = -a := by
  sorry

lemma CFC.abs_of_isSelfAdjoint {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A]
    {a : A} (ha : IsSelfAdjoint a) :
    CFC.abs a = CFC.cfcₙ (‖·‖) a := by
  sorry

lemma CFC.abs_isSelfAdjoint {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    IsSelfAdjoint (CFC.abs a) := by
  sorry

lemma CFC.abs_star_mul_comm {A} [NonUnitalRing A] [StarRing A]
    (a : A) :
    CFC.abs (star a * a) = CFC.abs (a * star a) := by
  sorry

lemma CFC.abs_le_abs_add_abs {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a b : A) :
    CFC.abs a ≤ CFC.abs (a + b) + CFC.abs b := by
  sorry

lemma CFC.abs_add_le {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a b : A) :
    ‖CFC.abs (a + b)‖ ≤ ‖CFC.abs a‖ + ‖CFC.abs b‖ := by
  sorry

lemma CFC.norm_le_abs {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖a‖ ≤ ‖CFC.abs a‖ := by
  sorry

lemma CFC.abs_le_norm {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖CFC.abs a‖ ≤ ‖a‖ := by
  sorry

lemma CFC.abs_continuous {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    :
    Continuous (CFC.abs : A → A) := by
  sorry

lemma CFC.abs_lipschitz {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] :
    LipschitzWith 1 (CFC.abs : A → A) := by
  sorry

lemma CFC.abs_uniformContinuous {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] :
    UniformContinuous (CFC.abs : A → A) := by
  sorry

lemma CFC.abs_star_isometry {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] :
    Isometry (CFC.abs : A → A) := by
  sorry

lemma CFC.abs_isometry_on_selfAdjoint
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] :
    Isometry (fun a : {a : A // IsSelfAdjoint a} ↦
      ⟨CFC.abs a, by
        have : IsSelfAdjoint (CFC.abs (a : A)) := by
          sorry
        simpa using this⟩) := by
  sorry

lemma CFC.abs_smul_real
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A]
    (r : ℝ) (a : A) :
    CFC.abs (r • a) = |r| • CFC.abs a := by
  sorry

lemma CFC.abs_smul_nnreal
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A]
    (r : ℝ≥0) (a : A) :
    CFC.abs (r • a) = r • CFC.abs a := by
  sorry

lemma CFC.abs_isPos (A) [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    0 ≤ CFC.abs a := by
  sorry

lemma CFC.abs_posPart {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    CFC.abs a = a⁺ + a⁻ := by
  sorry

lemma CFC.abs_eq_posPart_sub_negPart {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    CFC.abs a = (a⁺ - a⁻) + (2 • a⁻) := by
  sorry

lemma CFC.abs_posPart_le_abs {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    a⁺ ≤ CFC.abs a := by
  sorry

lemma CFC.abs_negPart_le_abs {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    a⁻ ≤ CFC.abs a := by
  sorry

lemma CFC.abs_posPart_eq (A) [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    CFC.abs a - a = 2 • a⁻ := by
  sorry

lemma CFC.abs_negPart_eq (A) [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    CFC.abs a + a = 2 • a⁺ := by
  sorry

lemma CFC.abs_coeSubtype {A} [NonUnitalRing A] [StarRing A]
    (S : Set A) (a : S) :
    CFC.abs (a : A) = CFC.abs a := by
  sorry

lemma CFC.abs_map_hom
    {A B} [NonUnitalRing A] [StarRing A] [NonUnitalRing B] [StarRing B]
    [TopologicalSpace A] [TopologicalSpace B]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [Module ℝ B] [SMulCommClass ℝ B B] [IsScalarTower ℝ B B]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [NonUnitalContinuousFunctionalCalculus ℝ B IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    [PartialOrder B] [StarOrderedRing B] [NonnegSpectrumClass ℝ B]
    (φ : A →⋆ₙ+* B) (a : A) :
    CFC.abs (φ a) = φ (CFC.abs a) := by
  sorry

lemma CFC.abs_isStarNormal {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) (ha : IsStarNormal a) :
    IsStarNormal (CFC.abs a) := by
  sorry

lemma CFC.abs_mul_commute
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    {a b : A} (h : IsStarNormal a) (h2 : Commute a b) :
    CFC.abs (a * b) = CFC.abs (b * a) := by
  sorry

lemma CFC.abs_pow_nnrpow
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) (n : ℕ) :
    CFC.abs (a ^ n) ^ (2 : ℝ≥0) = (star (a ^ n) * (a ^ n)) := by
  sorry

lemma CFC.abs_pow_two_eq_pow_star_mul_self
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs (a ^ n) ^ (2 : ℕ) = star (a ^ n) * (a ^ n) := by
  sorry

lemma CFC.abs_posPart_le {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    {a b : A} (h : a ≤ b) :
    a⁺ ≤ CFC.abs b := by
  sorry

lemma CFC.abs_negPart_le {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    {a b : A} (h : a ≤ b) :
    a⁻ ≤ CFC.abs b := by
  sorry

lemma CFC.abs_spectrum_subset
    {𝕜 A} [RCLike 𝕜]
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A] [PartialOrder A]
    [StarOrderedRing A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [Module 𝕜 A] [IsScalarTower 𝕜 A A] [SMulCommClass 𝕜 A A]
    [NonUnitalContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [NonnegSpectrumClass ℝ A] [IsTopologicalRing A] [T2Space A]
    (a : A) :
    spectrum 𝕜 (CFC.abs a) ⊆ {z : 𝕜 | ∃ w ∈ spectrum 𝕜 a, z = ‖w‖} := by
  sorry

lemma CFC.abs_quasispectrum_subset
    {𝕜 A} [RCLike 𝕜]
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A] [PartialOrder A]
    [StarOrderedRing A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [Module 𝕜 A] [IsScalarTower 𝕜 A A] [SMulCommClass 𝕜 A A]
    [NonUnitalContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [NonnegSpectrumClass ℝ A] [IsTopologicalRing A] [T2Space A]
    (a : A) :
    quasispectrum 𝕜 (CFC.abs a) ⊆
      {z : 𝕜 | ∃ w ∈ quasispectrum 𝕜 a, z = ‖w‖} := by
  sorry

lemma CFC.abs_mul_commute_abs
    {A} [NonUnitalRing A] [StarRing A]
    (a b : A) (h : Commute a b) :
    CFC.abs (a * b) = CFC.abs (b * a) := by
  sorry

lemma CFC.abs_add_sq_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a b : A) :
    ‖CFC.abs (a + b)‖^2 ≤ (‖CFC.abs a‖ + ‖CFC.abs b‖)^2 := by
  sorry

lemma CFC.abs_eq_zero_of_star_mul_self_eq_zero
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) (h : star a * a = 0) :
    CFC.abs a = 0 := by
  sorry

lemma CFC.abs_le_of_star_mul_self_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    {a b : A} (h : star a * a ≤ star b * b) :
    ‖CFC.abs a‖ ≤ ‖CFC.abs b‖ := by
  sorry

lemma CFC.abs_star_mul_self_le_abs_mul_abs
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖star a * a‖ ≤ ‖CFC.abs a * CFC.abs a‖ := by
  sorry

lemma CFC.abs_le_abs_add_abs'
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a b : A) :
    ‖CFC.abs a‖ ≤ ‖CFC.abs (a + b)‖ + ‖CFC.abs b‖ := by
  sorry

lemma CFC.abs_star_mul_self_eq_abs_sq
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖star a * a‖ = ‖CFC.abs a‖^2 := by
  sorry

lemma CFC.abs_sq_nonneg
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a : A) :
    0 ≤ ‖CFC.abs a‖^2 := by
  sorry

lemma CFC.abs_eq_sqrt_star_mul_self
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a : A) :
    CFC.abs a = CFC.sqrt (star a * a) := by
  sorry

lemma CFC.abs_le_abs_of_star_mul_self_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    {a b : A} (h : ‖star a * a‖ ≤ ‖star b * b‖) :
    ‖CFC.abs a‖ ≤ ‖CFC.abs b‖ := by
  sorry

lemma CFC.abs_pow_two_norm
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖CFC.abs a‖^2 = ‖a‖^2 := by
  sorry

lemma CFC.abs_pow_even
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs (a ^ (2 * n)) = CFC.abs (a ^ n * a ^ n) := by
  sorry

lemma CFC.abs_pow_odd
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs (a ^ (2 * n + 1)) = CFC.abs (a ^ (2 * n) * a) := by
  sorry

lemma CFC.abs_mul_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a b : A) :
    ‖CFC.abs (a * b)‖ ≤ ‖CFC.abs a‖ * ‖CFC.abs b‖ := by
  sorry

lemma CFC.abs_star_eq_abs_norm
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a : A) :
    ‖CFC.abs (star a)‖ = ‖CFC.abs a‖ := by
  sorry

lemma CFC.abs_star_mul_eq
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (star a * a) = CFC.abs (a * star a) := by
  sorry

lemma CFC.abs_mul_star_eq
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (a * star a) = CFC.abs (star a * a) := by
  sorry

lemma CFC.abs_star_star
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (star (star a)) = CFC.abs a := by
  sorry

lemma CFC.abs_map_involutive
    {A} [NonUnitalRing A] [StarRing A] :
    Function.Involutive (CFC.abs : A → A) → False := by
  sorry

lemma CFC.abs_sup_le
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] [Sup A]
    {a b c : A} (ha : CFC.abs a ≤ c) (hb : CFC.abs b ≤ c) :
    CFC.abs (a ⊔ b) ≤ c := by
  sorry

lemma CFC.abs_inf_le
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A] [Inf A]
    {a b c : A} :
    CFC.abs (a ⊓ b) ≤ CFC.abs a ⊓ CFC.abs b := by
  sorry

lemma CFC.abs_monotone
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    {a b : A} (h : a ≤ b) :
    CFC.abs a ≤ CFC.abs b := by
  sorry

lemma CFC.abs_antitone_neg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    {a b : A} (h : a ≤ b) :
    CFC.abs (-b) ≤ CFC.abs (-a) := by
  sorry

lemma CFC.abs_iterate
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    (Function.iterate CFC.abs n) a = CFC.abs a := by
  sorry

lemma CFC.abs_idempotent
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (CFC.abs a) = CFC.abs a := by
  sorry

lemma CFC.abs_pow_eq_star_mul_self_pow
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs a ^ (2 * n) = (star a * a) ^ n := by
  sorry

lemma CFC.abs_star_mul_self_commute
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    Commute (CFC.abs a) (star a * a) := by
  sorry

lemma CFC.abs_star_mul_self_isSelfAdjoint
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    IsSelfAdjoint (CFC.abs a * CFC.abs a) := by
  sorry

lemma CFC.abs_le_of_le_of_nonneg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    {a b : A} (h1 : a ≤ b) (h2 : 0 ≤ b) :
    CFC.abs a ≤ b := by
  sorry

lemma CFC.abs_star_mul_self_le_abs_sq
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖star a * a‖ ≤ ‖CFC.abs a‖^2 := by
  sorry

lemma CFC.abs_norm_eq_norm_abs
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖CFC.abs a‖ = ‖a‖ := by
  sorry

lemma CFC.abs_mul_self_nonneg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    0 ≤ CFC.abs a * CFC.abs a := by
  sorry

lemma CFC.abs_mul_star_self_nonneg
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [PartialOrder A] [StarOrderedRing A]
    (a : A) :
    0 ≤ star a * a := by
  sorry

lemma CFC.abs_sub_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a b : A) :
    ‖CFC.abs (a - b)‖ ≤ ‖CFC.abs a‖ + ‖CFC.abs b‖ := by
  sorry
