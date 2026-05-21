import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.dft_plancherel {N : ℕ} [NeZero N]
    (f g : ZMod N → ℂ) :
    ∑ x, f x * Complex.conj (g x) =
      (1 / N : ℂ) * ∑ j, ZMod.𝓕 f j * Complex.conj (ZMod.𝓕 g j) := by
  sorry
