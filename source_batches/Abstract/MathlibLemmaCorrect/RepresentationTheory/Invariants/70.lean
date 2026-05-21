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
lemma FDRep.invariantsEquivFDRepHom_surjective
    (X Y : FDRep k G) :
    Function.Surjective (linHom.invariantsEquivFDRepHom X Y) := by
  sorry

end RepCat

/-! ## Lemmas about `linHom.invariantsEquivRepHom` -/

section LinHom

open CategoryTheory Representation linHom

variable [CommRing k] [Group G]

variable {X Y Z : Rep k G}

end LinHom
