import Mathlib

theorem Complex.hasDerivAt_im_exp (x : ℂ) :
    HasDerivAt (fun z => (Complex.exp z).im) ((Complex.exp x).im) x := by
  sorry
