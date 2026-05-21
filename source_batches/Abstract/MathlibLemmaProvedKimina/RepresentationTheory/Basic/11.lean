import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/

-- 12. The top submodule is always invariant
theorem Representation.subrepresentation_top
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] (ρ : Representation k G V) :
    ∀ g : G, (⊤ : Submodule k V) ≤ (⊤ : Submodule k V).comap (ρ g) := by
  intro g
  intro x hx
  simp at hx ⊢