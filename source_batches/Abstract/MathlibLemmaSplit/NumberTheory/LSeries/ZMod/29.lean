import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.dft_convolution {N : ℕ} [NeZero N]
    (f g : ZMod N → ℂ) :
    ZMod.𝓕 (fun x ↦ ∑ y, f y * g (x - y)) =
      fun x ↦ ZMod.𝓕 f x * ZMod.𝓕 g x := by
  sorry
