import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


namespace Polynomial

/-- If two polynomials have the same derivative and agree at a point,
then their Newton maps coincide at that point. -/
lemma newtonMap_eq_newtonMap_of_derivative_eq_aeval_eq
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S)
    (hderiv : derivative P = derivative Q)
    (hval : aeval x P = aeval x Q) :
    newtonMap P x = newtonMap Q x := by
  -- We know that hval : aeval x P = aeval x Q and hderiv : derivative P = derivative Q
  -- We also showed h2 : aeval x (derivative P) = aeval x (derivative Q)
  -- Since newtonMap is defined in terms of aeval and derivative,
  -- and both of these are equal for P and Q, we can try:
  simp only [newtonMap]
  all_goals try aesop
  all_goals try simp_all [hval, hderiv]

end Polynomial