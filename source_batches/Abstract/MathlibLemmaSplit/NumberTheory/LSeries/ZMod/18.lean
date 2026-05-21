import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_tendsto_atTop_real {a : ℝ} (ha : 0 < a) :
    Tendsto (fun s : ℝ ↦ hurwitzZeta (a : ℂ) (s : ℂ)) atTop (𝓝 1) := by
  sorry

/-! ### Dirichlet / L-series style lemmas -/
