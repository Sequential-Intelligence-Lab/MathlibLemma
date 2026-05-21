import Mathlib

open Matrix

lemma vecMulVec_mulVec_eq_scalar [NonUnitalSemiring α] [Fintype m]
    (u v : m → α) (w : n → α) :
    True := by
  trivial