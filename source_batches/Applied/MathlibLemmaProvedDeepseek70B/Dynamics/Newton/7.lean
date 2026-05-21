import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Polynomial.newtonMap_X_sub_C
    {R S : Type*} [CommRing R] [Field S] [Algebra R S]
    (a : R) (x : S) :
    (Polynomial.X - Polynomial.C a).newtonMap x =
      algebraMap R S a := by
  -- Simplify the Newton map expression using the definition and properties of the polynomial and its derivative.
  simp [Polynomial.newtonMap, Polynomial.derivative_X_sub_C, mul_comm, sub_eq_add_neg, add_assoc]
  -- The simplification shows that the Newton map for the polynomial X - a is indeed the constant map to a.
  <;> ring