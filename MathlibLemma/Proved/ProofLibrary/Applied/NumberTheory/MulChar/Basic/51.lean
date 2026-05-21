import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulChar.preimage_one_submonoid
    {R : Type*} [CommMonoid R] {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R') :
    ∀ a b, χ a = 1 → χ b = 1 → χ (a * b) = 1 := by
  intro a b h₁ h₂
  have h_mul : χ (a * b) = χ a * χ b := by
    apply χ.map_mul
  
  have h_subst : χ (a * b) = 1 * 1 := by
    rw [h_mul]
    rw [h₁, h₂]
    <;> simp [mul_one]
  
  have h_final : χ (a * b) = 1 := by
    rw [h_subst]
    <;> simp [one_mul]
  
  exact h_final
