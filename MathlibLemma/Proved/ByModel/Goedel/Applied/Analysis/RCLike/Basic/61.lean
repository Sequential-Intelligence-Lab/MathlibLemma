import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma rclike_conj_add {K : Type*} [RCLike K] (z w : K) :
    star (z + w) = star z + star w := by
  have h_main : star (z + w) = star z + star w := by
    apply star_add
  exact h_main
  
lemma complex_conj_add (z w : ℂ) :
    star (z + w) = star z + star w := by
  have h_main : star (z + w) = star z + star w := by
    apply star_add
  exact h_main
  
lemma complex_isROrC_conj_add (z w : ℂ) :
    star (z + w) = star z + star w := by
  have h_main : star (z + w) = star z + star w := by
    simp [Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.conj_re, Complex.conj_im, star]
    <;>
    (try constructor <;> simp [add_assoc, add_left_comm, add_comm]) <;>
    ring_nf <;>
    simp_all [Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.conj_re, Complex.conj_im, star]
    <;>
    norm_num
    <;>
    linarith
  exact h_main