import Mathlib

lemma diag_blockDiagonal' [Zero α] (M : ι → Matrix n n α) (i : ι × n) :
    diag (Matrix.blockDiagonal M) ⟨i.1, i.2⟩ = (M i.1) i.2 i.2 := by
  sorry
