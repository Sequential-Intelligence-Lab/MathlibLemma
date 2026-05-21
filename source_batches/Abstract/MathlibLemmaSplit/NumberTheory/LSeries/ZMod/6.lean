import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma AnalyticOnNhd.map_eq_const_of_bddReal {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOnNhd ℂ f s)
    (hs : IsPreconnected s)
    (hbdd : ∀ z ∈ s, |(f z).re| ≤ 1) :
    ∀ᵉ z ∈ s, f z = (Classical.choice (nonempty_subtype.mpr ⟨0, by simp⟩) : ℂ) := by
  sorry
