import Mathlib

lemma bernoulliFun_hasDerivAt_complex (k : ℕ) :
    HasDerivAt (fun z : ℂ => (bernoulliFun k z.re)) (fun z => k * bernoulliFun (k - 1) z.re) := by
  sorry
