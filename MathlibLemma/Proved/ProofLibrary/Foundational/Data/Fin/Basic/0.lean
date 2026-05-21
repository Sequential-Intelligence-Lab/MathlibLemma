import Mathlib

lemma Fin.eq_zero_of_val_eq_zero {n : ℕ} (i : Fin n) (h : i.val = 0) :
    i = ⟨0, by
      -- proof that 0 < n, obtained from i.is_lt : i.val < n and h : i.val = 0
      simpa [h] using i.is_lt⟩ := by
  -- Now show the two Fin elements are equal by comparing their values.
  ext
  simpa [h]
