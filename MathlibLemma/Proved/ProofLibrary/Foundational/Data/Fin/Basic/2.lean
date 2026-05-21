import Mathlib

lemma Fin.ext_val_iff {n : ℕ} {i j : Fin n} : i.val = j.val ↔ i = j := by
  simpa [Fin.ext_iff] using (Fin.ext_iff (i := i) (j := j)).symm
