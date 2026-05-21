import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulChar.toUnitHom_apply_eq
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') (u : Rˣ) :
    χ u = χ.toUnitHom u := by
  have h : (χ.toUnitHom u : R') = χ u := by
    simp [Units.ext_iff]
    <;>
    (try simp_all [MulChar.coe_apply]) <;>
    (try aesop) <;>
    (try rfl)
  
  have h₂ : χ u = χ.toUnitHom u := by
    -- Use the fact that the coercion of χ.toUnitHom u to R' is χ u to conclude the proof.
    simpa using h
  
  apply h₂