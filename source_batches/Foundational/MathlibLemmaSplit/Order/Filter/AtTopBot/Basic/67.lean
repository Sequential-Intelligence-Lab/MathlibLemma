import Mathlib

lemma Filter.atBot_le_of_subseq_nat {f : ℕ → ℕ}
    (hf : StrictMono f) :
    Filter.atBot ≤ Filter.comap f Filter.atBot := by
  sorry
