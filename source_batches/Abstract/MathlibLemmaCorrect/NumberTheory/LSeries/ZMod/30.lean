import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.dft_translate {N : ℕ} [NeZero N]
    (f : ZMod N → ℂ) (a : ZMod N) :
    ZMod.𝓕 (fun x ↦ f (x + a)) =
      fun j ↦ ZMod.stdAddChar (a * j) * ZMod.𝓕 f j := by
  sorry
