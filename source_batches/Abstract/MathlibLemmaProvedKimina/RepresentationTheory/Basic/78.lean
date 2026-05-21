import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 79. linHom representation acts by conjugation on endomorphisms
lemma Representation.linHom_End
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (g : G) (f : V →ₗ[k] V) :
    (Representation.linHom ρ ρ g f) = ρ g ∘ₗ f ∘ₗ ρ g⁻¹ := by
  -- This follows from the definition of the linHom representation.
  -- By definition, for a linear map f : V →ₗ[k] W, we have
  -- (linHom ρ σ g) f = σ g ∘ₗ f ∘ₗ ρ g⁻¹
  -- In our case, σ = ρ, so this becomes
  -- (linHom ρ ρ g) f = ρ g ∘ₗ f ∘ₗ ρ g⁻¹
  -- which is exactly what we want.
  simp [Representation.linHom]
  all_goals try { 
    ext x 
    all_goals try { 
      simp_all [LinearMap.comp_apply]
      all_goals try { 
        ring_nf <;> omega
      }
    }
  }