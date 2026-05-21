import Mathlib

variable {R S T : Type*}
variable [CommMonoidWithZero R] [CommMonoidWithZero S] [CommMonoidWithZero T]
variable {n m d k : ℕ}

open DirichletCharacter

/-
Dirichlet character specific lemmas
-/

lemma DirichletCharacter.ext_iff_apply {χ ψ : DirichletCharacter R n} :
    χ = ψ ↔ ∀ x : ZMod n, χ x = ψ x := by
  sorry

lemma DirichletCharacter.ext_iff_apply_units {χ ψ : DirichletCharacter R n} :
    χ = ψ ↔ ∀ x : (ZMod n)ˣ, χ x = ψ x := by
  sorry

lemma DirichletCharacter.eq_iff_toUnitHom_eq {χ ψ : DirichletCharacter R n} :
    χ = ψ ↔ χ.toUnitHom = ψ.toUnitHom := by
  sorry

lemma DirichletCharacter.eq_of_eq_on_units
    {χ ψ : DirichletCharacter R n} (h : ∀ u : (ZMod n)ˣ, χ u = ψ u) : χ = ψ := by
  sorry

lemma DirichletCharacter.toUnitHom_injective :
    Function.Injective (DirichletCharacter.toUnitHom (n := n) (R := R)) := by
  sorry

lemma DirichletCharacter.map_neg_one_sq (χ : DirichletCharacter R n) :
    χ (-1 : ZMod n) ^ 2 = 1 := by
  sorry

lemma DirichletCharacter.map_neg_one_inv (χ : DirichletCharacter R n) :
    χ (-1 : ZMod n)⁻¹ = χ (-1 : ZMod n) := by
  sorry

lemma DirichletCharacter.map_neg_one_pow_two (χ : DirichletCharacter R n) :
    χ (-1 : ZMod n) ^ 2 = (1 : R) := by
  sorry

lemma DirichletCharacter.map_neg {χ : DirichletCharacter R n} (x : ZMod n) :
    χ (-x) = χ (-1) * χ x := by
  sorry

lemma DirichletCharacter.map_add_units_eq {χ : DirichletCharacter R n}
    (a : (ZMod n)ˣ) (b : ZMod n) (hb : IsUnit b) :
    χ (a + b) = χ a * χ b := by
  sorry

lemma DirichletCharacter.map_zmod_cast (χ : DirichletCharacter R n) (k : ℕ) :
    χ (ZMod.cast (a := n) (b := n) (k : ZMod n)) = χ k := by
  sorry

lemma DirichletCharacter.map_zmod_natCast (χ : DirichletCharacter R n) (k : ℕ) :
    χ (k : ZMod n) = χ (ZMod.ofNat k) := by
  sorry

lemma DirichletCharacter.map_zmod_intCast (χ : DirichletCharacter R n) (z : ℤ) :
    χ (z : ZMod n) = χ (Int.cast z) := by
  sorry

lemma DirichletCharacter.map_zero_iff_level_one (χ : DirichletCharacter R n) :
    χ 0 = 0 ↔ n ≠ 1 := by
  sorry

lemma DirichletCharacter.map_one_iff {χ : DirichletCharacter R n} :
    χ 1 = 1 := by
  sorry

lemma DirichletCharacter.map_unit_of_isUnit
    {χ : DirichletCharacter R n} {x : ZMod n} (hx : IsUnit x) :
    χ x ∈ (Units.map (algebraMap R R).toMonoidHom).range := by
  sorry

lemma DirichletCharacter.map_mul_eq_one_iff
    {χ : DirichletCharacter R n} {x y : ZMod n} :
    χ (x * y) = 1 ↔ χ x = χ y⁻¹ := by
  sorry

lemma DirichletCharacter.map_pow_eq_one_iff
    {χ : DirichletCharacter R n} {x : ZMod n} {k : ℕ} (hk : 0 < k) :
    χ (x ^ k) = 1 ↔ χ x ^ k = 1 := by
  sorry

lemma DirichletCharacter.order_dvd_totient
    {χ : DirichletCharacter R n} [NeZero n] :
    ∃ d : ℕ, d ∣ Nat.totient n ∧ χ ^ d = 1 := by
  sorry

lemma DirichletCharacter.map_coprime_pow_eq_one
    {χ : DirichletCharacter R n} {k : ℕ} (hk : Nat.Coprime k n) :
    χ (k : ZMod n) ^ Nat.totient n = 1 := by
  sorry

lemma DirichletCharacter.injective_iff_nontrivial
    (χ : DirichletCharacter R n) :
    Function.Injective χ ↔ ∀ x : ZMod n, χ x = 0 → x = 0 := by
  sorry

lemma DirichletCharacter.support_subset_units (χ : DirichletCharacter R n) :
    {x | χ x ≠ 0} ⊆ {x : ZMod n | IsUnit x} := by
  sorry

lemma DirichletCharacter.map_units_eq_zero_iff
    {χ : DirichletCharacter R n} {u : (ZMod n)ˣ} :
    χ u = 0 ↔ (0 : R) = 1 := by
  sorry

lemma DirichletCharacter.mul_comm (χ ψ : DirichletCharacter R n) :
    χ * ψ = ψ * χ := by
  sorry

lemma DirichletCharacter.mul_left_cancel
    {χ ψ φ : DirichletCharacter R n} (hχ : χ ≠ 0) :
    χ * ψ = χ * φ → ψ = φ := by
  sorry

lemma DirichletCharacter.mul_right_cancel
    {χ ψ φ : DirichletCharacter R n} (hχ : χ ≠ 0) :
    ψ * χ = φ * χ → ψ = φ := by
  sorry

lemma DirichletCharacter.isUnit_iff_ne_zero {χ : DirichletCharacter R n} :
    IsUnit χ ↔ χ ≠ 0 := by
  sorry

lemma DirichletCharacter.exists_pow_eq_one
    (χ : DirichletCharacter R n) [Finite (DirichletCharacter R n)] :
    ∃ k > 0, χ ^ k = 1 := by
  sorry

lemma DirichletCharacter.fintype_card_dvd_totient
    [Fintype (DirichletCharacter R n)] :
    (Fintype.card (DirichletCharacter R n)) ∣ Nat.totient n := by
  sorry

lemma DirichletCharacter.restrictToSubgroup
    (χ : DirichletCharacter R n) (H : Subgroup (ZMod n)) :
    MulChar H R := by
  sorry

lemma DirichletCharacter.restrictToUnits
    (χ : DirichletCharacter R n) :
    ((ZMod n)ˣ →* R) := by
  sorry

lemma DirichletCharacter.toUnitHom_surjective_iff
    [IsDomain R] [Fintype (DirichletCharacter R n)] :
    (Function.Surjective (DirichletCharacter.toUnitHom (R := R) (n := n))) ↔
      ∀ f : (ZMod n)ˣ →* Rˣ, ∃ χ, DirichletCharacter.toUnitHom (χ := χ) = f := by
  sorry

/-
Lemmas about changeLevel
-/

lemma DirichletCharacter.changeLevel_inj_iff
    {χ ψ : DirichletCharacter R n} {m : ℕ} [NeZero m] (hm : n ∣ m) :
    changeLevel (R := R) hm χ = changeLevel hm ψ ↔ χ = ψ := by
  sorry

lemma DirichletCharacter.changeLevel_inj_of_dvd
    {χ ψ : DirichletCharacter R n} {m : ℕ} (hm : n ∣ m) [NeZero m]
    (h : changeLevel (R := R) hm χ = changeLevel hm ψ) : χ = ψ := by
  sorry

lemma DirichletCharacter.changeLevel_surjective_iff
    {m : ℕ} (hm : n ∣ m) [NeZero m] :
    (∃ χ : DirichletCharacter R n, changeLevel (R := R) hm χ = 1) ↔
      (1 : DirichletCharacter R m) ∈ (changeLevel (R := R) hm).range := by
  sorry

lemma DirichletCharacter.changeLevel_comp_changeLevel
    {n m k : ℕ} (hm : n ∣ m) (hk : m ∣ k) (χ : DirichletCharacter R n) :
    changeLevel (R := R) (dvd_trans hm hk) χ =
      changeLevel hk (changeLevel hm χ) := by
  sorry

lemma DirichletCharacter.changeLevel_conductor_le
    {χ : DirichletCharacter R n} {m : ℕ} (hm : n ∣ m) :
    (changeLevel (R := R) hm χ).conductor ∣ n := by
  sorry

lemma DirichletCharacter.conductor_changeLevel_eq
    {χ : DirichletCharacter R n} {m : ℕ} (hm : n ∣ m) :
    (changeLevel (R := R) hm χ).conductor = χ.conductor := by
  sorry

lemma DirichletCharacter.changeLevel_primitiveCharacter
    (χ : DirichletCharacter R n) :
    changeLevel (R := R) χ.conductor_dvd_level χ.primitiveCharacter = χ := by
  sorry

lemma DirichletCharacter.changeLevel_primitiveCharacter_isPrimitive
    (χ : DirichletCharacter R n) :
    IsPrimitive (changeLevel (R := R) χ.conductor_dvd_level χ.primitiveCharacter) := by
  sorry

lemma DirichletCharacter.changeLevel_factorsThrough_conductor
    (χ : DirichletCharacter R n) :
    FactorsThrough (changeLevel (R := R) χ.conductor_dvd_level χ) χ.conductor := by
  sorry

/-
Lemmas about FactorsThrough and conductor
-/

lemma DirichletCharacter.FactorsThrough.trans
    {χ : DirichletCharacter R n} {d₁ d₂ : ℕ}
    (h₁ : χ.FactorsThrough d₁) (h₂ : (Classical.choose h₁.2).FactorsThrough d₂) :
    χ.FactorsThrough d₂ := by
  sorry

lemma DirichletCharacter.FactorsThrough.antisymm
    {χ : DirichletCharacter R n} {d₁ d₂ : ℕ}
    (h₁ : χ.FactorsThrough d₁) (h₂ : χ.FactorsThrough d₂)
    (hd : d₁ ∣ d₂) (hd' : d₂ ∣ d₁) : d₁ = d₂ := by
  sorry

lemma DirichletCharacter.FactorsThrough.mono
    {χ : DirichletCharacter R n} {d₁ d₂ : ℕ}
    (h₁ : χ.FactorsThrough d₁) (hd : d₂ ∣ d₁) :
    χ.FactorsThrough d₂ := by
  sorry

lemma DirichletCharacter.FactorsThrough.conductor_le
    {χ : DirichletCharacter R n} {d : ℕ}
    (hd : χ.FactorsThrough d) : χ.conductor ≤ d := by
  sorry

lemma DirichletCharacter.FactorsThrough.conductor_eq
    {χ : DirichletCharacter R n} {d : ℕ}
    (hd : χ.FactorsThrough d)
    (hmin : ∀ d', χ.FactorsThrough d' → d ≤ d') :
    χ.conductor = d := by
  sorry

lemma DirichletCharacter.conductor_le_iff
    (χ : DirichletCharacter R n) {d : ℕ} :
    χ.conductor ≤ d ↔ χ.FactorsThrough d := by
  sorry

lemma DirichletCharacter.conductor_min
    (χ : DirichletCharacter R n) :
    χ.FactorsThrough (χ.conductor) ∧
    ∀ d, χ.FactorsThrough d → χ.conductor ≤ d := by
  sorry

lemma DirichletCharacter.IsPrimitive.conductor_eq_level
    {χ : DirichletCharacter R n} (h : IsPrimitive χ) :
    χ.conductor = n := by
  sorry

lemma DirichletCharacter.IsPrimitive_iff_not_factorsThrough_smaller
    {χ : DirichletCharacter R n} :
    IsPrimitive χ ↔
      ¬∃ d < n, χ.FactorsThrough d := by
  sorry

lemma DirichletCharacter.factorsThrough_iff_conductor_dvd
    {χ : DirichletCharacter R n} {d : ℕ} :
    χ.FactorsThrough d ↔ χ.conductor ∣ d := by
  sorry

lemma DirichletCharacter.conductor_mul_dvd_lcm
    (χ : DirichletCharacter R n) (ψ : DirichletCharacter R m) :
    (DirichletCharacter.mul χ ψ).conductor ∣ Nat.lcm n m := by
  sorry

lemma DirichletCharacter.conductor_mul_le_lcm
    (χ : DirichletCharacter R n) (ψ : DirichletCharacter R m) :
    (DirichletCharacter.mul χ ψ).conductor ≤ Nat.lcm n m := by
  sorry

lemma DirichletCharacter.conductor_mul_eq_lcm_of_primitive
    (χ : DirichletCharacter R n) (ψ : DirichletCharacter R m)
    (hχ : χ.IsPrimitive) (hψ : ψ.IsPrimitive) :
    (DirichletCharacter.mul χ ψ).conductor = Nat.lcm n m := by
  sorry

lemma DirichletCharacter.conductor_divides_level'
    (χ : DirichletCharacter R n) :
    χ.conductor ∣ n := by
  sorry

lemma DirichletCharacter.primitiveCharacter_comp_changeLevel
    (χ : DirichletCharacter R n) :
    (changeLevel (R := R) χ.conductor_dvd_level χ.primitiveCharacter).primitiveCharacter
      = χ.primitiveCharacter := by
  sorry

/-
Even/Odd character lemmas
-/

section CommRing

variable [CommRing S] [CommRing T]
variable {m : ℕ} (ψ : DirichletCharacter S m)

lemma DirichletCharacter.Even_iff (ψ : DirichletCharacter S m) :
    ψ.Even ↔ ψ (-1) = 1 := by
  sorry

lemma DirichletCharacter.Odd_iff (ψ : DirichletCharacter S m) :
    ψ.Odd ↔ ψ (-1) = -1 := by
  sorry

lemma DirichletCharacter.Even.mul
    {χ ψ : DirichletCharacter S m} (hχ : χ.Even) (hψ : ψ.Even) :
    (χ * ψ).Even := by
  sorry

lemma DirichletCharacter.Odd.mul
    {χ ψ : DirichletCharacter S m} (hχ : χ.Odd) (hψ : ψ.Odd) :
    (χ * ψ).Even := by
  sorry

lemma DirichletCharacter.Even.mul_odd
    {χ ψ : DirichletCharacter S m} (hχ : χ.Even) (hψ : ψ.Odd) :
    (χ * ψ).Odd := by
  sorry

lemma DirichletCharacter.Odd.mul_even
    {χ ψ : DirichletCharacter S m} (hχ : χ.Odd) (hψ : ψ.Even) :
    (χ * ψ).Odd := by
  sorry

lemma DirichletCharacter.Even.inv
    {χ : DirichletCharacter S m} (hχ : χ.Even) :
    χ⁻¹.Even := by
  sorry

lemma DirichletCharacter.Odd.inv
    {χ : DirichletCharacter S m} (hχ : χ.Odd) :
    χ⁻¹.Odd := by
  sorry

lemma DirichletCharacter.Even.comp_changeLevel
    {n m : ℕ} (χ : DirichletCharacter S n) (hm : n ∣ m)
    (hχ : χ.Even) :
    (changeLevel (R := S) hm χ).Even := by
  sorry

lemma DirichletCharacter.Odd.comp_changeLevel
    {n m : ℕ} (χ : DirichletCharacter S n) (hm : n ∣ m)
    (hχ : χ.Odd) :
    (changeLevel (R := S) hm χ).Odd := by
  sorry

lemma DirichletCharacter.Even.primitiveCharacter
    {χ : DirichletCharacter S n} (hχ : χ.Even) :
    χ.primitiveCharacter.Even := by
  sorry

lemma DirichletCharacter.Odd.primitiveCharacter
    {χ : DirichletCharacter S n} (hχ : χ.Odd) :
    χ.primitiveCharacter.Odd := by
  sorry

lemma DirichletCharacter.Even.comp_ringHom
    {χ : DirichletCharacter S m} (hχ : χ.Even) (f : S →+* T) :
    (χ.comp f.toMonoidHom).Even := by
  sorry

lemma DirichletCharacter.Odd.comp_ringHom
    {χ : DirichletCharacter S m} (hχ : χ.Odd) (f : S →+* T) :
    (χ.comp f.toMonoidHom).Odd := by
  sorry

lemma DirichletCharacter.Even_iff_toUnitHom
    {χ : DirichletCharacter S m} :
    χ.Even ↔ χ.toUnitHom (-1) = 1 := by
  sorry

lemma DirichletCharacter.Odd_iff_toUnitHom
    {χ : DirichletCharacter S m} :
    χ.Odd ↔ χ.toUnitHom (-1) = -1 := by
  sorry

lemma DirichletCharacter.Even.conductor_odd_or_two
    {χ : DirichletCharacter S m} (hχ : χ.Even) :
    χ.conductor ∣ 2 ∨ χ.conductor = 1 := by
  sorry

lemma DirichletCharacter.Odd.conductor_ne_two
    {χ : DirichletCharacter S m} (hχ : χ.Odd) :
    χ.conductor ≠ 2 := by
  sorry

end CommRing

/-
Interactions with ring homs, base change, etc.
-/

section BaseChange

variable [CommMonoidWithZero S] [CommMonoidWithZero T]

lemma DirichletCharacter.map_range_eq_top
    (f : R →+* S) [IsLocalization R S] :
    (MulChar.restrictDomain (ZMod n) f.toMonoidHom).range = ⊤ := by
  sorry

lemma DirichletCharacter.comp_monoidHom_injective
    {f : S →* T} (hf : Function.Injective f)
    (χ ψ : DirichletCharacter S n)
    (h : χ.comp f = ψ.comp f) : χ = ψ := by
  sorry

lemma DirichletCharacter.comp_ringHom_injective
    {f : S →+* T} (hf : Function.Injective f)
    (χ ψ : DirichletCharacter S n)
    (h : χ.comp f.toMonoidHom = ψ.comp f.toMonoidHom) : χ = ψ := by
  sorry

lemma DirichletCharacter.comp_changeLevel_comm
    (χ : DirichletCharacter R n) (f : R →+* S) (hm : n ∣ m) :
    (changeLevel (R := S) hm (χ.comp f.toMonoidHom))
      = (changeLevel (R := R) hm χ).comp f.toMonoidHom := by
  sorry

lemma DirichletCharacter.conductor_comp
    (χ : DirichletCharacter R n) (f : R →+* S) :
    (χ.comp f.toMonoidHom).conductor = χ.conductor := by
  sorry

lemma DirichletCharacter.IsPrimitive.comp
    (χ : DirichletCharacter R n) (f : R →+* S) :
    χ.IsPrimitive → (χ.comp f.toMonoidHom).IsPrimitive := by
  sorry

end BaseChange

/-
Connections with characters (MulChar) on units and ZMod
-/

lemma DirichletCharacter.ofUnitHom_conductor_eq
    (φ : (ZMod n)ˣ →* Rˣ) :
    (MulChar.ofUnitHom φ : DirichletCharacter R n).conductor ∣ n := by
  sorry

lemma DirichletCharacter.ofUnitHom_isPrimitive_iff
    (φ : (ZMod n)ˣ →* Rˣ) :
    (MulChar.ofUnitHom φ : DirichletCharacter R n).IsPrimitive ↔
      ¬∃ d, d ∣ n ∧ d < n ∧
        (MulChar.ofUnitHom φ).FactorsThrough d := by
  sorry

lemma DirichletCharacter.toUnitHom_changeLevel
    (χ : DirichletCharacter R n) {m : ℕ} (hm : n ∣ m) :
    (changeLevel (R := R) hm χ).toUnitHom =
      χ.toUnitHom.comp (ZMod.unitsMap hm) := by
  sorry

lemma DirichletCharacter.toUnitHom_primitiveCharacter
    (χ : DirichletCharacter R n) :
    χ.primitiveCharacter.toUnitHom =
      χ.toUnitHom.comp (ZMod.unitsMap χ.conductor_dvd_level) := by
  sorry

lemma DirichletCharacter.toUnitHom_mul
    (χ : DirichletCharacter R n) (ψ : DirichletCharacter R m) :
    (DirichletCharacter.mul χ ψ).toUnitHom =
      (changeLevel (R := R) (Nat.dvd_lcm_left n m) χ).toUnitHom *
      (changeLevel (R := R) (Nat.dvd_lcm_right n m) ψ).toUnitHom := by
  sorry