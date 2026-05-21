import Mathlib

lemma diag_sum_fix {α ι n} [Fintype n] [DecidableEq n] [AddCommMonoid α]
    (s : Finset ι) (f : ι → Matrix n n α) :
    Matrix.diag (∑ i ∈ s, f i) = ∑ i ∈ s, Matrix.diag (f i) := by
  simpa using Matrix.diag_sum s f
