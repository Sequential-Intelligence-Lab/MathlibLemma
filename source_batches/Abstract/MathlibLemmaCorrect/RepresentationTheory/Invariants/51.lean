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
lemma averageMap_symm_of_isometry
    [IsROrC k] (h : ∀ g, (ρ g).Isometry) :
    ρ.averageMap.adjoint = ρ.averageMap := by
  sorry

end AverageMap

/-! ## Subgroup and quotient invariants -/

section SubgroupQuotient

variable [CommRing k] [Group G]
variable [AddCommGroup V] [Module k V]
variable (ρ : Representation k G V)

open Representation

variable (S : Subgroup G) [S.Normal]

end LinHom
