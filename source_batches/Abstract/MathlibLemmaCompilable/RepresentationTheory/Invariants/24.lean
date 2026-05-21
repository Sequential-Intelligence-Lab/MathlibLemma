import Mathlib

universe u v w

variable {k : Type u} {G H : Type v} {V W X : Type w}

/-! ## Lemmas about `GroupAlgebra.average` -/

section Average

variable [CommSemiring k] [Group G] [Fintype G]
variable [Invertible (Fintype.card G : k)]
variable [AddCommMonoid V] [Module k V]
variable (ρ : Representation k G V)

open MonoidAlgebra GroupAlgebra

lemma invariants_smul_closed
    (v : V) (hv : v ∈ ρ.invariants) (a : k) :
    a • v ∈ ρ.invariants := by
  sorry

end Average