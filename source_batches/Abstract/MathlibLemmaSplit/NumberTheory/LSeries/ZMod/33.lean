import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.LFunction_mul_character {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (χ : ZMod N →* ℂ) (s : ℂ) :
    ZMod.LFunction (fun x ↦ χ x * Φ x) s =
      ∑ j : ZMod N, χ j * ZMod.LFunction (fun x ↦ Φ (x + j)) s := by
  sorry
