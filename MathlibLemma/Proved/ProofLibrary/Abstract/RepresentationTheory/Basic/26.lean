import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace Representation

variable {k G V : Type*} [CommSemiring k] [Group G]
  [AddCommMonoid V] [Module k V]

def fixedSubmodule (ρ : Representation k G V) : Submodule k V where
  carrier := { v : V | ∀ g : G, ρ g v = v }
  zero_mem' := by
    intro g
    have h : (ρ g : V →ₗ[k] V) 0 = 0 := by
      apply LinearMap.map_zero
    simpa using h
  
  add_mem' := by
    intro v w hv hw
    intro g
    have h1 : ρ g v = v := hv g
    have h2 : ρ g w = w := hw g
    have h3 : (ρ g : V →ₗ[k] V) (v + w) = (ρ g : V →ₗ[k] V) v + (ρ g : V →ₗ[k] V) w := by
      apply LinearMap.map_add
    have h4 : (ρ g : V →ₗ[k] V) v = v := by simpa using h1
    have h5 : (ρ g : V →ₗ[k] V) w = w := by simpa using h2
    calc
      ρ g (v + w) = (ρ g : V →ₗ[k] V) (v + w) := rfl
      _ = (ρ g : V →ₗ[k] V) v + (ρ g : V →ₗ[k] V) w := by rw [h3]
      _ = v + w := by rw [h4, h5]
  
  smul_mem' := by
    intro c v hv
    intro g
    have h1 : ρ g v = v := hv g
    have h2 : (ρ g : V →ₗ[k] V) (c • v) = c • (ρ g : V →ₗ[k] V) v := by
      apply LinearMap.map_smul
    have h3 : (ρ g : V →ₗ[k] V) v = v := by simpa using h1
    calc
      ρ g (c • v) = (ρ g : V →ₗ[k] V) (c • v) := rfl
      _ = c • (ρ g : V →ₗ[k] V) v := by rw [h2]
      _ = c • v := by rw [h3]
  
lemma mem_fixedSubmodule_iff
    (ρ : Representation k G V) (v : V) :
    v ∈ ρ.fixedSubmodule ↔ ∀ g : G, ρ g v = v := by
  constructor
  · intro h
    simpa [fixedSubmodule] using h
  · intro h
    simpa [fixedSubmodule] using h
  
end Representation
