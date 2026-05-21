import Mathlib

lemma bernoulliFun_hasDerivAt_real (k : ℕ) :
    HasDerivAt (bernoulliFun k) (fun x => k * bernoulliFun (k - 1) x) := by
  sorry
