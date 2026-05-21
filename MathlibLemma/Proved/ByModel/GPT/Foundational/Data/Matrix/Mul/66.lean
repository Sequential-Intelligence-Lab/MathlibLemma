import Mathlib

lemma dotProduct_one_left [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    (fun _ => (1 : α)) ⬝ᵥ v = ∑ i, v i := by
  classical
  -- Unfold dotProduct and simplify using 1 * x = x
  simpa [dotProduct, one_mul]