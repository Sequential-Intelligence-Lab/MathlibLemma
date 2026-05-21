import Mathlib

lemma Fin.ext_val_iff {n : ℕ} {i j : Fin n} : i.val = j.val ↔ i = j := by
  constructor
  · intro h
    -- Use extensionality of Fin: equality of values implies equality of elements
    apply Fin.ext
    simpa using h
  · intro h
    -- From equality of elements, equality of their values follows by rewriting
    simpa [h]