import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.dft_negate {N : ℕ} [NeZero N]
    (f : ZMod N → ℂ) :
    ZMod.𝓕 (fun x ↦ f (-x)) = fun j ↦ ZMod.𝓕 f (-j) := by
  sorry
