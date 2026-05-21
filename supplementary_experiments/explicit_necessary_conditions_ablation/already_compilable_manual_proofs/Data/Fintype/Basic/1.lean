import Mathlib

lemma Fin.eq_of_veq {n : ℕ} {i j : Fin n} (h : (i : ℕ) = j) : i = j := by
  exact Fin.ext h
