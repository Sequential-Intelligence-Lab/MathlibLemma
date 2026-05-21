import Mathlib

open Matrix

lemma diagonal_ne_zero_iff
    {α n : Type _} [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d ≠ (0 : Matrix n n α) ↔ ∃ i, d i ≠ 0 := by
  constructor
  · intro h
    by_contra h'
    apply h
    ext i j
    by_cases hij : i = j
    · subst hij
      simp [not_exists, not_not] at h'
      simpa [h' i]
    · simp [Matrix.diagonal_apply_ne _ hij]
  · rintro ⟨i, hi⟩ hzero
    have hdiag : d i = 0 := by
      simpa using congrArg (fun M => M i i) hzero
    exact hi hdiag
