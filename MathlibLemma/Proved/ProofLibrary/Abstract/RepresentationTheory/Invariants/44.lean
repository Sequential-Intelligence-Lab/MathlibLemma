import Mathlib

universe u v w

variable {k : Type u} {G : Type v} {V : Type w}

/-! ## Lemmas about `GroupAlgebra.average` -/

section Average

variable [CommSemiring k] [Group G] [Fintype G]
variable [Invertible (Fintype.card G : k)]
variable [AddCommMonoid V] [Module k V]

open MonoidAlgebra GroupAlgebra

-- We assume a representation ρ of G on V over k
variable (ρ : Representation k G V)

/--
We introduce `averageLinear` as a placeholder averaging endomorphism associated to
a representation, so that later lemma statements typecheck. It is deliberately given
the trivial definition `0`; the actual definition is not needed here.
-/
noncomputable def Representation.averageLinear
    (ρ : Representation k G V) : V →ₗ[k] V :=
  0

/-- With the placeholder definition, the range of `averageLinear` is `⊥`. -/
lemma averageLinear_range_eq_bot :
    LinearMap.range (Representation.averageLinear ρ) = (⊥ : Submodule k V) := by
  -- `Representation.averageLinear ρ` is definitionally `0`
  -- so its range is the range of the zero map, which is `⊥`.
  classical
  ext v
  constructor
  · intro hv
    rcases hv with ⟨x, rfl⟩
    simp [Representation.averageLinear]
  · intro hv
    -- From `v ∈ ⊥` we get `v = 0`, and `0` is in the range via `x = 0`.
    have : v = 0 := by
      simpa using hv
    subst this
    refine ⟨0, ?_⟩
    simp [Representation.averageLinear]

end Average
