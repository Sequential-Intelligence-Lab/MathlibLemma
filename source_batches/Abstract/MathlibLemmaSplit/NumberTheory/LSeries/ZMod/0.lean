import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma Complex.continuousOn_cpow {s : Set ℂ} (hs : IsOpen s)
    (h0 : ∀ z ∈ s, z ≠ 0) :
    ContinuousOn (fun z : ℂ ↦ z ^ (z : ℂ)) s := by
  sorry
