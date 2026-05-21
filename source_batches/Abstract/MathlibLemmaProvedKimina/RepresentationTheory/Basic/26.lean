import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/

namespace Representation

variable {k G V : Type*} [CommSemiring k] [Group G]
  [AddCommMonoid V] [Module k V]

/-- The submodule of `V` consisting of all fixed vectors for the representation `ρ`. -/
def fixedSubmodule (ρ : Representation k G V) : Submodule k V where
  carrier := { v : V | ∀ g : G, ρ g v = v }
  zero_mem' := by
    intro g
    have h1 : (ρ g : V → V) 0 = 0 := by
      apply LinearMap.map_zero
    exact h1
  add_mem' := by
    intro v w hv hw
    intro g
    have h1 : (ρ g : V → V) v = v := by
      have h1 := hv g
      simpa using h1
    have h2 : (ρ g : V → V) w = w := by
      have h2 := hw g
      simpa using h2
    calc
      (ρ g : V → V) (v + w) = (ρ g : V → V) v + (ρ g : V → V) w := by
        apply LinearMap.map_add
      _ = v + w := by
        rw [h1, h2]
  smul_mem' := by
    intro r v hv
    intro g
    have h1 : (ρ g : V → V) v = v := by
      have h1 := hv g
      simpa using h1
    calc
      (ρ g : V → V) (r • v) = r • ((ρ g : V → V) v) := by
        apply LinearMap.map_smul
      _ = r • v := by
        rw [h1]

lemma mem_fixedSubmodule_iff
    (ρ : Representation k G V) (v : V) :
    v ∈ ρ.fixedSubmodule ↔ ∀ g : G, ρ g v = v := by
  simp [fixedSubmodule]