import Mathlib

theorem Complex.hasDerivAt_re_exp (x : ℂ) :
    HasDerivAt (fun z => (Complex.exp z).re) ((Complex.exp x).re) x := by
  sorry
