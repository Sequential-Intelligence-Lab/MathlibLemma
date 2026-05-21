import Mathlib

-- 13. Gauge is Lipschitz with respect to a fixed absorbent set, on bounded subsets
lemma gauge_lipschitz_onWith
    {E : Type*} [NormedField ℝ] [NormedAddCommGroup E] [NormedSpace ℝ E]
    (U : Set E) (hU₀ : (0 : E) ∈ Interior U) :
    ∀ R > 0, ∃ K > 0, LipschitzOnWith K (gauge U) {x : E | ‖x‖ ≤ R} := by
  sorry
