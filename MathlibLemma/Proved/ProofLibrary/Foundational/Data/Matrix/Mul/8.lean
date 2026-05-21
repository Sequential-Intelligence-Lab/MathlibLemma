import Mathlib

lemma dotProduct_mul_left [Fintype m] [Semiring α]
    (a : α) (v w : m → α) :
    (fun i => a * v i) ⬝ᵥ w = a * (v ⬝ᵥ w) := by
  classical
  -- Unfold the definition of dotProduct on both sides
  unfold dotProduct
  -- Now the goal is:
  -- (∑ i, (a * v i) * w i) = a * ∑ i, v i * w i
  calc
    ∑ i, (a * v i) * w i
        = ∑ i, a * (v i * w i) := by
          -- Rewrite each summand (a * v i) * w i as a * (v i * w i)
          refine Finset.sum_congr rfl ?_
          intro i hi
          -- (a * v i) * w i = a * (v i * w i) by associativity
          simp [mul_assoc]
    _ = a * ∑ i, v i * w i := by
          -- Factor out a from the sum using Finset.mul_sum
          simpa [Finset.mul_sum, mul_comm, mul_left_comm, mul_assoc]
