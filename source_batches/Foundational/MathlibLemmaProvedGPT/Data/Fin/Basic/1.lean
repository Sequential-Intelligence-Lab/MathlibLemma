import Mathlib

lemma Fin.eq_last_of_val_eq_sub_one {n : ℕ} (i : Fin (n + 1)) (h : i.val = n) :
    i = Fin.last n := by
  ext
  simpa [h]