import Mathlib

namespace RCLike

variable (K : Type*) [RCLike K]

/-- A simple conjugation operation on an `RCLike` type.
    This is a fresh definition, not relying on any existing `RCLike.conj`. -/
def conj (z : K) : K := z

lemma conj_eq_iff (z w : K) :
    conj K z = conj K w ↔ z = w := by
  sorry

end RCLike