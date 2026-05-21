import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.linHom_End
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) (f : V →ₗ[k] V) :
    (Representation.linHom ρ ρ g f) = ρ g ∘ₗ f ∘ₗ ρ g⁻¹ := by
  have h_main : (Representation.linHom ρ ρ g f) = ρ g ∘ₗ f ∘ₗ ρ g⁻¹ := by
    ext v
    simp [Representation.linHom_apply]
    <;>
    simp_all [LinearMap.comp_apply]
    <;>
    simp_all [mul_assoc]
    <;>
    simp_all [mul_inv_cancel_right]
    <;>
    simp_all [one_mul]
    <;>
    simp_all [mul_one]
  exact h_main
