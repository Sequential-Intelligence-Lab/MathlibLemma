import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.LFunction_additive_twist {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (a : ℤ) (s : ℂ) :
    ZMod.LFunction (fun x ↦ Φ x * Complex.exp (2 * π * Complex.I * a * x.val / N)) s =
      ∑ j : ZMod N, ZMod.𝓕 Φ j *
        expZeta (ZMod.toAddCircle (j + a)) s := by
  sorry

/-! ### Completed L-function: zeros, growth, symmetry -/
