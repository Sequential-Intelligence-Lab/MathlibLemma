import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

open MonoidAlgebra GroupAlgebra

section Average

variable [CommSemiring k] [Group G] [Fintype G] [Invertible (Fintype.card G : k)]
variable [AddCommMonoid V] [Module k V]

lemma invariants_mono
    {ρ₁ ρ₂ : Representation k G V}
    (h : ∀ g v, ρ₂ g v = ρ₁ g v) :
    ρ₂.invariants ≤ ρ₁.invariants := by
  intro v hv
  have h1 : ∀ g : G, ρ₂ g v = v := by
    have h2 : v ∈ ρ₂.invariants := hv
    simpa using h2
  have h2 : ∀ g : G, ρ₁ g v = v := by
    intro g
    have eq1 : ρ₂ g v = v := h1 g
    have eq2 : ρ₂ g v = ρ₁ g v := h g v
    rw [eq2] at eq1
    exact eq1
  simpa using h2
