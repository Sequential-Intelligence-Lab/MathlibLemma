import Mathlib

lemma Fin.succ_lt_iff {n : ℕ} {i j : Fin n} :
    i.succ < j.succ ↔ i < j := by
  simpa using (Fin.succ_lt_succ_iff (i := i) (j := j))