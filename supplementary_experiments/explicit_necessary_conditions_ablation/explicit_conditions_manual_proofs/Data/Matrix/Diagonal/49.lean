import Mathlib

lemma diag_finset_sum' {α ι n : Type _} [AddCommMonoid α] [Fintype n]
    (s : Finset ι) (f : ι → Matrix n n α) :
    Matrix.diag (∑ i ∈ s, f i) = ∑ i ∈ s, Matrix.diag (f i) := by
  simpa using Matrix.diag_sum s f
