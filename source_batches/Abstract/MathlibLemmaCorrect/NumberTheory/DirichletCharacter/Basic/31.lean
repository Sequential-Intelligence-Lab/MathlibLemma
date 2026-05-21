import Mathlib


variable {R S T : Type*}
variable [CommMonoidWithZero R] [CommMonoidWithZero S] [CommMonoidWithZero T]
variable {n m d k : ℕ}

open DirichletCharacter

/-
Dirichlet character specific lemmas
-/
lemma DirichletCharacter.toUnitHom_surjective_iff
    [IsDomain R] [Fintype (DirichletCharacter R n)] :
    (Function.Surjective (DirichletCharacter.toUnitHom (R := R) (n := n))) ↔
      ∀ f : (ZMod n)ˣ →* Rˣ, ∃ χ, DirichletCharacter.toUnitHom (χ := χ) = f := by
  sorry

/-
Lemmas about changeLevel
-/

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
