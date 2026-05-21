import Mathlib

/-- For matrices over a commutative ring, define a Newton map associated to the characteristic
polynomial. -/
lemma Matrix.newtonMap_charpoly
    {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    (A : Matrix n n R) :
    (Polynomial.charpoly A).newtonMap A =
      A - (Ring.inverse ((Polynomial.charpoly A).derivative.eval₂
        (algebraMap R (Matrix n n R)) A))
          * (Polynomial.charpoly A).eval₂ (algebraMap R (Matrix n n R)) A := by
  sorry
