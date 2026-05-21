import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/

-- 35. Compatibility of `asGroupHom` with group inverse
theorem Representation.asGroupHom_inv
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) :
    ρ.asGroupHom g⁻¹ = (ρ.asGroupHom g)⁻¹ := by 
  -- Use the fact that `asGroupHom` is a group hom, so it preserves inverses
  have h2 : ∀ x : G, ρ.asGroupHom (x⁻¹) = (ρ.asGroupHom x)⁻¹ := by
    intro x
    apply map_inv
  specialize h2 g
  simpa using h2