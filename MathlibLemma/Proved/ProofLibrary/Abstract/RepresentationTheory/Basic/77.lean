import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.dual_contragredient
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) (g : G) (f : Module.Dual k V) (v : V) :
    (Representation.dual ρ g f) v = f (ρ g⁻¹ v) := by
  have h_main : (Representation.dual ρ g f) v = f (ρ g⁻¹ v) := by
    simp [Representation.dual, LinearMap.comp_apply]
    <;>
    simp_all [Representation.dual, LinearMap.comp_apply]
    <;>
    rfl
  
  exact h_main
