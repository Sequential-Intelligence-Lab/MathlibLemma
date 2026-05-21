import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LFunction_residue_at_one_unique {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (c : ℂ)
    (hres : Tendsto (fun s ↦ (s - 1) * ZMod.LFunction Φ s) (𝓝[≠] 1) (𝓝 c)) :
    c = ∑ j, Φ j / N := by
  sorry
