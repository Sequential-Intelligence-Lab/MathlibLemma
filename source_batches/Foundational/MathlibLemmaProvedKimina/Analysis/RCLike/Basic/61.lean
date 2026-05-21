import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


-- Conjugation over an RCLike type
lemma rclike_conj_add {K : Type*} [RCLike K] (z w : K) :
    star (z + w) = star z + star w := by
  exact star_add z w

-- Conjugation over ℂ using the star operation
lemma complex_conj_add (z w : ℂ) :
    star (z + w) = star z + star w := by
  simp [Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, 
        Complex.I_re, Complex.I_im]

-- Conjugation over ℂ viewed as an IsROrC type (ℂ has an IsROrC instance)
lemma complex_isROrC_conj_add (z w : ℂ) :
    star (z + w) = star z + star w := by
  apply rclike_conj_add