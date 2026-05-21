import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

def Representation.restrictSubgroup
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) :
    Representation k H V := by
  have h_main : Representation k H V := by
    refine' {
      toFun := ρ.toFun ∘ (fun h : H => h.val),
      map_one' := by
        simp [ρ.map_one]
      map_mul' := by
        intro h₁ h₂
        simp [Subgroup.coe_mul, ρ.map_mul]
        <;>
        rfl
    }
  
  exact h_main
