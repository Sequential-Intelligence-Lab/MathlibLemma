import Mathlib

/-- The Newton map is compatible with base change along a flat algebra morphism. -/
lemma Polynomial.newtonMap_baseChange_flat
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T]
    [IsScalarTower R S T] [IsScalarTower R T T]
    (P : R[X])
    (hflat : IsFlat R T)
    (x : T) :
    (P.map (algebraMap R T)).newtonMap x =
      P.newtonMap x := by
  sorry
