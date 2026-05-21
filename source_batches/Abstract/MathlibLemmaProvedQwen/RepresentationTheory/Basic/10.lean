import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 11. The trivial submodule is always invariant
lemma Representation.subrepresentation_bot
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V) :
    ∀ g : G, (⊥ : Submodule k V) ≤ (⊥ : Submodule k V).comap (ρ g) := by
  intro g
  intro x hx
  rw [Submodule.mem_bot] at hx
  subst hx
  rw [Submodule.mem_comap]
  rw [LinearMap.map_zero]
  exact Submodule.zero_mem _