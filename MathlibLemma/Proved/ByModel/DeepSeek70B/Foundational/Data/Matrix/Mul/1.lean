import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_eq_sum_mul [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) :
    v ⬝ᵥ w = ∑ i, v i * w i := by
  -- Use the definition of the dot product for finite-dimensional spaces.
  rw [dotProduct]
  -- Simplify the expression using the properties of the dot product and the orthonormality of the standard basis vectors.
  <;> simp [Finset.sum_conj]
  -- Use the Aesop tactic to handle any remaining simplifications and logical steps.
  <;> aesop