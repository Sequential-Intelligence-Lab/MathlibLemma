import Mathlib

-- 60. `coindResAdjunction` is compatible with conjugation by an element of G.
lemma coindResAdjunction_conj
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (g : G) :
    (Rep.coindResAdjunction k (S.map (MulAut.conj g).toMonoidHom)) =
      (Rep.coindResAdjunction k S) := by
  sorry
