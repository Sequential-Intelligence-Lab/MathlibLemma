import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma AnalyticOnNhd.const_of_strictMono_re_im {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    (hs : IsPreconnected s)
    (hne : ∃ z₁ z₂ ∈ s, f z₁ ≠ f z₂)
    (hmono : ∀ᵉ z ∈ s, StrictMono (fun t : ℝ ↦ (f (z + t)).re)) :
    False := by
  sorry
