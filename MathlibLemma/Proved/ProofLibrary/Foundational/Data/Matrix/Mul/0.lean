import Mathlib

lemma dotProduct_eq_zero_of_forall_ne [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) (h : ∀ i, v i = 0 ∨ w i = 0) :
    v ⬝ᵥ w = 0 := by
  classical
  -- Unfold the definition of the dot product
  unfold dotProduct
  -- Show the sum of `v i * w i` is equal to the sum of constant zero
  have hsum : (∑ i : m, v i * w i) = ∑ i : m, (0 : α) := by
    refine Finset.sum_congr rfl ?_ 
    intro i hi
    rcases h i with hi' | hi'
    · -- Case `v i = 0`
      simpa [hi']
    · -- Case `w i = 0`
      simpa [hi']
  -- The sum of zeros is zero, so the dot product is zero
  simpa [hsum]
