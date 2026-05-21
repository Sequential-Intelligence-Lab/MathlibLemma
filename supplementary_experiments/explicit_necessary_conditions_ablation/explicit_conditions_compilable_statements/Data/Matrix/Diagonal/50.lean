import Mathlib

lemma diagonal_finset_sum_fixed2
    {α ι n : Type _} [AddCommMonoid α] [DecidableEq n] [Fintype n]
    (s : Finset ι) (f : ι → n → α) :
    Matrix.diagonal (fun i => ∑ j ∈ s, f j i) =
      ∑ j ∈ s, Matrix.diagonal (f j) := by
  sorry