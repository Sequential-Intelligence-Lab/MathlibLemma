import Mathlib

open Matrix

variable {ι n α : Type _} [Fintype ι] [DecidableEq ι] [Fintype n] [DecidableEq n]

lemma diag_sum [AddCommMonoid α]
    (s : Finset ι) (f : ι → Matrix n n α) :
    Matrix.diag (∑ i ∈ s, f i) = ∑ i ∈ s, Matrix.diag (f i) := by
  simpa using Matrix.diag_sum s f
