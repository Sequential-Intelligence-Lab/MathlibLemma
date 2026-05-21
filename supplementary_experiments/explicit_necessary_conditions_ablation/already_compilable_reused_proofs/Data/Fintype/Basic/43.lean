import Mathlib

lemma List.finRange_nodup (n : ℕ) :
    (List.finRange n).Nodup := by
  simpa using List.nodup_finRange n
