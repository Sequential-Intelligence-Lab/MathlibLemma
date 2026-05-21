import Mathlib

lemma Fin.add_right_cancel_iff {n : ℕ} {i j k : Fin n} :
    i + k = j + k ↔ i = j := by
  simpa using
    (add_right_cancel_iff (a := i) (b := j) (c := k) :
      i + k = j + k ↔ i = j)
