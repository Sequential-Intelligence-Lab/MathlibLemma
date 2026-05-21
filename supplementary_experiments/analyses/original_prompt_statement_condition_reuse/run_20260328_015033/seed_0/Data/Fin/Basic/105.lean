import Mathlib

open Fin

lemma Fin.castLT_strictMono {m n : ℕ} (h : m < n) :
    StrictMono (Fin.castLT · h) := by
  sorry