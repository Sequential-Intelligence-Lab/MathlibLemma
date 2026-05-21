import Mathlib


/-
Lemma ideas revolve around:

* `GroupAlgebra.average`: its algebraic properties, interaction with representations,
  tensor products, duals, subrepresentations, quotients.
* `Representation.invariants`: lattice properties, functoriality, compatibility with
  direct sums, tensor products, duals, restriction/induction, quotient representations,
  and categorical properties in `Rep` and `FDRep`.
* `linHom.invariantsEquivRepHom`: naturality, behavior under composition, etc.
* Interaction with other Mathlib structures: `LinearEquiv`, `Submodule`, `Subrepresentation`,
  categorical functors, adjunction properties, traces, characters (where available), etc.

All lemmas below are just statements with `sorry`. They are intended to be nontrivial
(i.e. not immediate from simp-like automation).
-/

universe u v w

variable {k : Type u} {G H : Type v} {V W X : Type w}

/-! ## Lemmas about `GroupAlgebra.average` -/

section Average

variable [CommSemiring k] [Group G] [Fintype G] [Invertible (Fintype.card G : k)]

open MonoidAlgebra GroupAlgebra
lemma invariants_comp_subtype
    (S : Submodule k V)
    (ρS : Representation k G S)
    (h : ∀ g : G, ρV g ∘ₗ S.subtype = S.subtype ∘ₗ ρS g) :
    (ρS.invariants.map S.subtype) ≤ ρV.invariants := by
  sorry

end InvariantsMaps

/-! ## Interactions with direct sums and tensor products -/

section InvariantsOps

variable [CommRing k] [Group G]
variable [AddCommGroup V] [AddCommGroup W] [AddCommGroup X]
variable [Module k V] [Module k W] [Module k X]

open Representation

variable (ρV : Representation k G V)
variable (ρW : Representation k G W)
variable (ρX : Representation k G X)

end LinHom
