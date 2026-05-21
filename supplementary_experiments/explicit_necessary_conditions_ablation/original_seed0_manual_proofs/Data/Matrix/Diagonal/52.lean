import Mathlib

open Matrix

lemma diagonal_nonempty_iff
    [Fintype n] [DecidableEq n] [Zero α]
    {d : n → α} :
    (∃ i, d i ≠ 0) ↔ Matrix.diagonal d ≠ (0 : Matrix n n α) := by
  constructor
  · rintro ⟨i, hi⟩ hzero
    have hdiag : d i = 0 := by
      simpa using congrArg (fun M => M i i) hzero
    exact hi hdiag
  · intro h
    contrapose! h
    ext i j
    by_cases hij : i = j
    · subst hij
      simpa [h i]
    · simp [Matrix.diagonal_apply_ne _ hij]
