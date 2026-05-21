import Mathlib

-- 59. `resIndAdjunction` is compatible with conjugation by an element of G.
lemma resIndAdjunction_conj
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (g : G) :
    (Rep.resIndAdjunction k (S.map (MulAut.conj g).toMonoidHom)) =
      (Rep.resIndAdjunction k S) := by
  sorry
