import Mathlib

lemma Fin.val_inj_iff {n : ℕ} {i j : Fin n} : (i : ℕ) = j ↔ i = j := by
  constructor
  · intro h
    -- `h` is really `i.val = j.val`
    apply Fin.ext
    simpa using h
  · intro h
    -- Coerce the equality `i = j` to ℕ
    simpa [h]
