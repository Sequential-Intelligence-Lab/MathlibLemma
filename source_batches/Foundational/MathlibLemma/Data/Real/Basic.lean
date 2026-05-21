import Mathlib

lemma Real.ext {x y : ℝ} (h : x.cauchy = y.cauchy) : x = y := by
  sorry

lemma Real.eq_iff_cauchy_eq (x y : ℝ) : x = y ↔ x.cauchy = y.cauchy := by
  sorry

lemma Real.cauchy_injective : Function.Injective (fun x : ℝ => x.cauchy) := by
  sorry

lemma Real.cauchy_inj {x y : ℝ} : x.cauchy = y.cauchy → x = y := by
  sorry

lemma Real.cauchy_inj_iff {x y : ℝ} : x.cauchy = y.cauchy ↔ x = y := by
  sorry

lemma Real.cauchy_zero_iff {x : ℝ} : x.cauchy = 0 ↔ x = 0 := by
  sorry

lemma Real.cauchy_one_iff {x : ℝ} : x.cauchy = 1 ↔ x = 1 := by
  sorry

lemma Real.cauchy_add_eq_iff {x y z : ℝ} :
    (x + y).cauchy = z.cauchy ↔ x.cauchy + y.cauchy = z.cauchy := by
  sorry

lemma Real.cauchy_sub_eq_iff {x y z : ℝ} :
    (x - y).cauchy = z.cauchy ↔ x.cauchy - y.cauchy = z.cauchy := by
  sorry

lemma Real.cauchy_mul_eq_iff {x y z : ℝ} :
    (x * y).cauchy = z.cauchy ↔ x.cauchy * y.cauchy = z.cauchy := by
  sorry

lemma Real.cauchy_inv_eq_iff {x y : ℝ} :
    (x⁻¹).cauchy = y.cauchy ↔ x.cauchy⁻¹ = y.cauchy := by
  sorry

lemma Real.cauchy_neg_eq_iff {x y : ℝ} :
    (-x).cauchy = y.cauchy ↔ -x.cauchy = y.cauchy := by
  sorry

lemma Real.cauchy_eq_natCast (x : ℝ) (n : ℕ) :
    x.cauchy = n ↔ x = n := by
  sorry

lemma Real.cauchy_eq_intCast (x : ℝ) (z : ℤ) :
    x.cauchy = z ↔ x = z := by
  sorry

lemma Real.cauchy_eq_ratCast (x : ℝ) (q : ℚ) :
    x.cauchy = q ↔ x = q := by
  sorry

lemma Real.cauchy_eq_nnratCast (x : ℝ) (q : ℚ≥0) :
    x.cauchy = q ↔ x = q := by
  sorry

lemma Real.eq_iff_mk_eq {f g : CauSeq ℚ abs} :
    Real.mk f = Real.mk g ↔ f ≈ g := by
  sorry

lemma Real.mk_injective : Function.Injective (Real.mk) := by
  sorry

lemma Real.mk_const_rat (q : ℚ) :
    Real.mk (CauSeq.const abs q) = (q : ℝ) := by
  sorry

lemma Real.mk_const_int (z : ℤ) :
    Real.mk (CauSeq.const abs z) = (z : ℝ) := by
  sorry

lemma Real.mk_const_nat (n : ℕ) :
    Real.mk (CauSeq.const abs n) = (n : ℝ) := by
  sorry

lemma Real.mk_add_mk (f g : CauSeq ℚ abs) :
    Real.mk f + Real.mk g = Real.mk (f + g) := by
  sorry

lemma Real.mk_sub_mk (f g : CauSeq ℚ abs) :
    Real.mk f - Real.mk g = Real.mk (f - g) := by
  sorry

lemma Real.mk_mul_mk (f g : CauSeq ℚ abs) :
    Real.mk f * Real.mk g = Real.mk (f * g) := by
  sorry

lemma Real.mk_neg_mk (f : CauSeq ℚ abs) :
    -Real.mk f = Real.mk (-f) := by
  sorry

lemma Real.mk_inv_mk (f : CauSeq ℚ abs) :
    (Real.mk f)⁻¹ = Real.mk (f⁻¹) := by
  sorry

lemma Real.mk_div_mk (f g : CauSeq ℚ abs) :
    Real.mk f / Real.mk g = Real.mk (f / g) := by
  sorry

lemma Real.mk_zero_iff {f : CauSeq ℚ abs} :
    Real.mk f = 0 ↔ f ≈ 0 := by
  sorry

lemma Real.mk_one_iff {f : CauSeq ℚ abs} :
    Real.mk f = 1 ↔ f ≈ 1 := by
  sorry

lemma Real.mk_pos_iff {f : CauSeq ℚ abs} :
    0 < Real.mk f ↔ CauSeq.Pos f := by
  sorry

lemma Real.mk_le_mk_iff {f g : CauSeq ℚ abs} :
    Real.mk f ≤ Real.mk g ↔ f ≤ g := by
  sorry

lemma Real.mk_lt_mk_iff {f g : CauSeq ℚ abs} :
    Real.mk f < Real.mk g ↔ f < g := by
  sorry

lemma Real.ofCauchy_injective :
    Function.Injective (fun x : CauSeq.Completion.Cauchy (abs : ℚ → ℚ) => (⟨x⟩ : ℝ)) := by
  sorry

lemma Real.cauchy_surjective :
    Function.Surjective (fun x : ℝ => x.cauchy) := by
  sorry

lemma Real.equivCauchy_apply (x : ℝ) :
    Real.equivCauchy x = x.cauchy := by
  sorry

lemma Real.equivCauchy_symm_apply (x : CauSeq.Completion.Cauchy (abs : ℚ → ℚ)) :
    Real.equivCauchy.symm x = Real.ofCauchy x := by
  sorry

lemma Real.ringEquivCauchy_apply (x : ℝ) :
    Real.ringEquivCauchy x = x.cauchy := by
  sorry

lemma Real.ringEquivCauchy_symm_apply
    (x : CauSeq.Completion.Cauchy (abs : ℚ → ℚ)) :
    Real.ringEquivCauchy.symm x = Real.ofCauchy x := by
  sorry

lemma Real.cauchy_natCast_inj {m n : ℕ} :
    (m : ℝ).cauchy = n ↔ m = n := by
  sorry

lemma Real.cauchy_intCast_inj {m n : ℤ} :
    (m : ℝ).cauchy = n ↔ m = n := by
  sorry

lemma Real.cauchy_ratCast_inj {p q : ℚ} :
    (p : ℝ).cauchy = q ↔ p = q := by
  sorry

lemma Real.cauchy_nnratCast_inj {p q : ℚ≥0} :
    (p : ℝ).cauchy = q ↔ p = q := by
  sorry

lemma Real.zero_ne_one_cauchy :
    (0 : ℝ).cauchy ≠ (1 : ℝ).cauchy := by
  sorry

lemma Real.cauchy_ne_iff_ne {x y : ℝ} :
    x.cauchy ≠ y.cauchy ↔ x ≠ y := by
  sorry

lemma Real.cauchy_add_natCast (x : ℝ) (n : ℕ) :
    (x + n : ℝ).cauchy = x.cauchy + n := by
  sorry

lemma Real.cauchy_add_intCast (x : ℝ) (z : ℤ) :
    (x + z : ℝ).cauchy = x.cauchy + z := by
  sorry

lemma Real.cauchy_add_ratCast (x : ℝ) (q : ℚ) :
    (x + q : ℝ).cauchy = x.cauchy + q := by
  sorry

lemma Real.cauchy_sub_natCast (x : ℝ) (n : ℕ) :
    (x - n : ℝ).cauchy = x.cauchy - n := by
  sorry

lemma Real.cauchy_sub_intCast (x : ℝ) (z : ℤ) :
    (x - z : ℝ).cauchy = x.cauchy - z := by
  sorry

lemma Real.cauchy_sub_ratCast (x : ℝ) (q : ℚ) :
    (x - q : ℝ).cauchy = x.cauchy - q := by
  sorry

lemma Real.cauchy_mul_natCast (x : ℝ) (n : ℕ) :
    (x * n : ℝ).cauchy = x.cauchy * n := by
  sorry

lemma Real.cauchy_mul_intCast (x : ℝ) (z : ℤ) :
    (x * z : ℝ).cauchy = x.cauchy * z := by
  sorry

lemma Real.cauchy_mul_ratCast (x : ℝ) (q : ℚ) :
    (x * q : ℝ).cauchy = x.cauchy * q := by
  sorry

lemma Real.cauchy_pow (x : ℝ) (n : ℕ) :
    (x ^ n : ℝ).cauchy = x.cauchy ^ n := by
  sorry

lemma Real.cauchy_zsmul (x : ℝ) (z : ℤ) :
    (z • x : ℝ).cauchy = z • x.cauchy := by
  sorry

lemma Real.cauchy_nsmul (x : ℝ) (n : ℕ) :
    (n • x : ℝ).cauchy = n • x.cauchy := by
  sorry

lemma Real.cauchy_zsmul_eq (x : ℝ) (z : ℤ) :
    (z • x).cauchy = z • x.cauchy := by
  sorry

lemma Real.cauchy_abs_rat (q : ℚ) :
    (abs (q : ℝ)).cauchy = abs q := by
  sorry

lemma Real.cauchy_nonneg_iff {x : ℝ} :
    0 ≤ x ↔ 0 ≤ x.cauchy := by
  sorry

lemma Real.cauchy_nonpos_iff {x : ℝ} :
    x ≤ 0 ↔ x.cauchy ≤ 0 := by
  sorry

lemma Real.cauchy_lt_iff {x y : ℝ} :
    x < y ↔ x.cauchy < y.cauchy := by
  sorry

lemma Real.cauchy_le_iff {x y : ℝ} :
    x ≤ y ↔ x.cauchy ≤ y.cauchy := by
  sorry

lemma Real.cauchy_sup (x y : ℝ) :
    (x ⊔ y : ℝ).cauchy = x.cauchy ⊔ y.cauchy := by
  sorry

lemma Real.cauchy_inf (x y : ℝ) :
    (x ⊓ y : ℝ).cauchy = x.cauchy ⊓ y.cauchy := by
  sorry

lemma Real.mk_sup_mk (f g : CauSeq ℚ abs) :
    (Real.mk f ⊔ Real.mk g) = Real.mk (f ⊔ g) := by
  sorry

lemma Real.mk_inf_mk (f g : CauSeq ℚ abs) :
    (Real.mk f ⊓ Real.mk g) = Real.mk (f ⊓ g) := by
  sorry

lemma Real.cauchy_min (x y : ℝ) :
    (min x y : ℝ).cauchy = min x.cauchy y.cauchy := by
  sorry

lemma Real.cauchy_max (x y : ℝ) :
    (max x y : ℝ).cauchy = max x.cauchy y.cauchy := by
  sorry

lemma Real.cauchy_sgn (x : ℝ) :
    (Real.sign x : ℝ).cauchy = Real.sign x.cauchy := by
  sorry

lemma Real.cauchy_ne_zero_iff {x : ℝ} :
    x.cauchy ≠ 0 ↔ x ≠ 0 := by
  sorry

lemma Real.inv_cauchy_ne_zero {x : ℝ} (hx : x ≠ 0) :
    (x⁻¹).cauchy ≠ 0 := by
  sorry

lemma Real.cauchy_inv_nonzero {x : ℝ} (hx : x.cauchy ≠ 0) :
    (x⁻¹).cauchy = x.cauchy⁻¹ := by
  sorry

lemma Real.inv_eq_iff_eq_inv {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    x⁻¹ = y⁻¹ ↔ x = y := by
  sorry

lemma Real.eq_of_pow_two_eq {x y : ℝ} (h : x ^ 2 = y ^ 2) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x = y := by
  sorry

lemma Real.eq_of_sq_eq_sq {x y : ℝ} (h : x ^ 2 = y ^ 2) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x = y := by
  sorry

lemma Real.nonneg_of_sq_eq_self {x : ℝ} (h : x ^ 2 = x) : 0 ≤ x := by
  sorry

lemma Real.IsPowMul.comp {R S : Type*} [Monoid R] [Monoid S]
    {f : R → ℝ} {g : S → R} (hf : IsPowMul f) (hg : IsPowMul g) :
    IsPowMul (fun x : S => f (g x)) := by
  sorry

lemma Real.IsPowMul.comp_ring_hom {R : Type*} [Monoid R]
    (f : R → ℝ) (hf : IsPowMul f) (φ : S →* R) :
    IsPowMul fun s => f (φ s) := by
  sorry

lemma IsPowMul.mul {R : Type*} [Monoid R]
    {f g : R → ℝ} (hf : IsPowMul f) (hg : IsPowMul g) :
    IsPowMul fun x => f x * g x := by
  sorry

lemma IsPowMul.const (R : Type*) [Monoid R] (c : ℝ) :
    IsPowMul fun _ : R => c := by
  sorry

lemma IsPowMul.id (R : Type*) [Monoid R] :
    IsPowMul (fun x : ℝ => x) := by
  sorry

lemma IsPowMul.one {R : Type*} [Monoid R] :
    IsPowMul (fun _ : R => (1 : ℝ)) := by
  sorry

lemma IsPowMul.map_pow {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (a : R) (n : ℕ) (hn : 1 ≤ n) :
    f (a ^ n) = f a ^ n := by
  sorry

lemma IsPowMul.map_pow_le {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (a : R) (n : ℕ) (hn : 1 ≤ n) :
    |f (a ^ n)| = |f a ^ n| := by
  sorry

lemma IsPowMul.map_pow_succ {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (a : R) (n : ℕ) :
    f (a ^ (n + 1)) = f a ^ (n + 1) := by
  sorry

lemma IsPowMul.map_pow_two {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (a : R) :
    f (a ^ 2) = f a ^ 2 := by
  sorry

lemma IsPowMul.map_one_eq_one_or_zero {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) :
    f 1 = 0 ∨ f 1 = 1 := by
  sorry

lemma IsPowMul.map_one_eq_one_of_pos {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (h1 : 0 < f 1) :
    f 1 = 1 := by
  sorry

lemma IsPowMul.map_one_ge_zero {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) :
    0 ≤ f 1 := by
  sorry

lemma IsPowMul.map_one_eq_one_of_le {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (h1 : 1 ≤ f 1) :
    f 1 = 1 := by
  sorry

lemma RingHom.IsBoundedWrt.comp {α β γ : Type*} [Ring α] [Ring β] [Ring γ]
    {nα : α → ℝ} {nβ : β → ℝ} {nγ : γ → ℝ}
    {f : α →+* β} {g : β →+* γ}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nβ nγ g) :
    RingHom.IsBoundedWrt nα nγ (g.comp f) := by
  sorry

lemma RingHom.IsBoundedWrt_id {α : Type*} [Ring α] (n : α → ℝ) :
    RingHom.IsBoundedWrt n n (RingHom.id α) := by
  sorry

lemma RingHom.IsBoundedWrt_zero {α β : Type*} [Ring α] [Ring β] (nα : α → ℝ) (nβ : β → ℝ) :
    RingHom.IsBoundedWrt nα nβ (0 : α →+* β) := by
  sorry

lemma RingHom.IsBoundedWrt_mul_const {α β : Type*} [Ring α] [Ring β]
    (nα : α → ℝ) (nβ : β → ℝ) (f : α →+* β) (c : β) :
    RingHom.IsBoundedWrt nα nβ f →
      RingHom.IsBoundedWrt nα nβ
        (f.comp (RingHom.mul (RingHom.id α) c)) := by
  sorry

lemma RingHom.IsBoundedWrt_of_le {α : Type*} [Ring α]
    {nα nα' : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    (h : ∀ x, nα x ≤ nα' x)
    {f : α →+* β} (hf : RingHom.IsBoundedWrt nα nβ f) :
    RingHom.IsBoundedWrt nα' nβ f := by
  sorry

lemma RingHom.IsBoundedWrt_of_ge {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ nβ' : β → ℝ}
    (h : ∀ x, nβ x ≤ nβ' x)
    {f : α →+* β} (hf : RingHom.IsBoundedWrt nα nβ f) :
    RingHom.IsBoundedWrt nα nβ' f := by
  sorry

lemma RingHom.IsBoundedWrt_mul {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f g : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nα nβ g) :
    RingHom.IsBoundedWrt nα nβ
      (f * g) := by
  sorry

lemma RingHom.IsBoundedWrt_add {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f g : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nα nβ g) :
    RingHom.IsBoundedWrt nα nβ (f + g) := by
  sorry

lemma RingHom.IsBoundedWrt_neg {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f) :
    RingHom.IsBoundedWrt nα nβ (-f) := by
  sorry

lemma RingHom.IsBoundedWrt_sub {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f g : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nα nβ g) :
    RingHom.IsBoundedWrt nα nβ (f - g) := by
  sorry

lemma RingHom.IsBoundedWrt_const {α β : Type*} [Ring α] [Ring β]
    (nα : α → ℝ) (nβ : β → ℝ) (c : β) :
    RingHom.IsBoundedWrt nα nβ
      (RingHom.comp (RingHom.id α) (RingHom.intCast β)) := by
  sorry

lemma RingHom.IsBoundedWrt_of_norm_le {α β : Type*} [NormedRing α] [NormedRing β]
    (f : α →+* β) :
    RingHom.IsBoundedWrt (fun x => ‖x‖) (fun y => ‖y‖) f := by
  sorry

lemma Real.mul_add_one_le_add_one_pow' {a : ℝ} (ha : 0 ≤ a) (b : ℕ) :
    (a * b + 1 : ℝ) ≤ (a + 1) ^ b := by
  sorry

lemma Real.mul_add_one_le_pow_succ {a : ℝ} (ha : 0 ≤ a) (b : ℕ) :
    (a * (b + 1) + 1 : ℝ) ≤ (a + 1) ^ (b + 1) := by
  sorry

lemma Real.mul_add_one_le_pow_two {a : ℝ} (ha : 0 ≤ a) :
    (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
  sorry

lemma Real.mul_add_one_le_pow_of_le {a : ℝ} {b c : ℕ}
    (ha : 0 ≤ a) (hbc : b ≤ c) :
    (a * b + 1 : ℝ) ≤ (a + 1) ^ c := by
  sorry

lemma Real.mul_add_one_lt_add_one_pow {a : ℝ} (ha : 0 < a) (b : ℕ) :
    (a * b + 1 : ℝ) < (a + 1) ^ b := by
  sorry

lemma Real.mul_add_one_strict_mono (b : ℕ) :
    StrictMono fun a : ℝ => a * b + 1 := by
  sorry

lemma Real.pow_strict_mono_on_pos (n : ℕ) (hn : 2 ≤ n) :
    StrictMonoOn (fun x : ℝ => x ^ n) {x | 0 < x} := by
  sorry
