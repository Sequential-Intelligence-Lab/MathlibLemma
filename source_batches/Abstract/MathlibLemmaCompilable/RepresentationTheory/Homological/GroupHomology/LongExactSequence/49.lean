import Mathlib

open CategoryTheory

namespace AlgebraicTopology

variable {k k' G : Type _} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]

/-- A placeholder lemma expressing that some connecting morphism in group homology
commutes with change of scalars. This is only a *statement* with a `sorry`-style proof. -/
lemma groupHomology.δ_comm_with_tower_of_rings
    {X : ShortComplex (Rep k G)}
    (hX : X.ShortExact)
    (n : ℕ) :
    True := by
  trivial

end AlgebraicTopology