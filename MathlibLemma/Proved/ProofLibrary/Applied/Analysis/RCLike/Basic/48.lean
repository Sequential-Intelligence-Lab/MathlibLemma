import Mathlib

/-- Nonnegative norm is preserved under complex conjugation (for `ℂ`). -/
lemma nnnorm_conj' (z : ℂ) :
    ‖star z‖₊ = ‖z‖₊ := by
  simpa using (nnnorm_star z)

/-- Nonnegative norm is preserved under conjugation for an `RCLike` type. -/
lemma RCLike.nnnorm_conj' (K : Type*) [RCLike K] (z : K) :
    ‖star z‖₊ = ‖z‖₊ := by
  simpa using (nnnorm_star z)
