import Mathlib

namespace Polynomial

/-- The lemma is false in general without the assumption that `P'(x)` is a unit in `S`.
Mathlib's `Ring.inverse a` is defined as `0` if `a` is not a unit.
If `P'(x)` is not a unit in `S`, the Newton step in `S` is effectively zero
(i.e., `newtonMap` acts as the identity).
However, its image `f (P'(x))` might become a unit in `T`,
causing the RHS to perform a valid Newton step. Thus, the equality fails. -/
lemma newtonMap_comp_AlgHom_apply
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T]
    (P : R[X]) (f : S →ₐ[R] T) (x : S) :
    f (Polynomial.newtonMap P x) =
      Polynomial.newtonMap (Polynomial.map (algebraMap R T) P) (f x) := by
  sorry

end Polynomial
