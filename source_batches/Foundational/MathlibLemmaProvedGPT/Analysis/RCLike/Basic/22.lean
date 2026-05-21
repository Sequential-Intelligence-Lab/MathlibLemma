import Mathlib

lemma RCLike.re_of_real_smul (K : Type*) [RCLike K] (x : ℝ) (z : K) :
    RCLike.re ((x : K) * z) = x * RCLike.re z := by
  -- The scalar action of ℝ on K is given by (x : K) * z, and
  -- `RCLike.re_smul` states `RCLike.re (x • z) = x * RCLike.re z`.
  -- `simp` bridges `x • z` with `((x : K) * z)`.
  simpa using (RCLike.re_smul (x) (z))