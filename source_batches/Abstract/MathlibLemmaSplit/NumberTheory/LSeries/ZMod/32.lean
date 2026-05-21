import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.LFunction_translate_argument {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (a : ZMod N) (s : ℂ) :
    ZMod.LFunction (fun x ↦ Φ (x + a)) s =
      ZMod.LFunction Φ s * ZMod.LFunction (fun x ↦ ZMod.stdAddChar (a * x)) s := by
  sorry
