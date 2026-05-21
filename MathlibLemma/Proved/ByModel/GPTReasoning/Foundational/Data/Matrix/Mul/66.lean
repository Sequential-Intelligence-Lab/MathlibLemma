import Mathlib

lemma dotProduct_one_left [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    (fun _ => (1 : α)) ⬝ᵥ v = ∑ i, v i := by
  -- `dotProduct` is defined as `∑ i, v i * w i`, so this is just `∑ i, 1 * v i`
  -- which simplifies to `∑ i, v i`.
  simpa [dotProduct]