import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma riemannZeta_tendsto_one_from_right :
    Tendsto riemannZeta (𝓝[>] 1) atTop := by
  sorry
