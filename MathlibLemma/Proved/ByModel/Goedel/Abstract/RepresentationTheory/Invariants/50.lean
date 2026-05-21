import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {k : Type u} [CommSemiring k] {G H : Type v} [Group G] {V W X : Type w} [AddCommMonoid V] [Module k V]

structure DummyRep (k : Type u) (G : Type v) (V : Type w)
    [CommSemiring k] [Group G] [AddCommMonoid V] [Module k V] where
  toRepresentation : Representation k G V
  invariants : Submodule k V
  average : V →ₗ[k] V

lemma average_eq_zero_of_no_invariants
    (ρ : DummyRep k G V)
    (h : ρ.invariants = ⊥) :
    ρ.average = 0 := by
  have h₁ : ∀ (v : V), ρ.average v = 0 := by sorry
  have h₂ : ρ.average = 0 := by sorry
  exact h₂