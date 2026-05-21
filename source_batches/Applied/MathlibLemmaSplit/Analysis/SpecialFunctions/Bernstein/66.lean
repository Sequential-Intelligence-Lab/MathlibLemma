import Mathlib

-- 67. A lemma about gauge convergence implying sup norm convergence in normed spaces
lemma tendsto_gauge_to_supNorm
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {α : Type*} {l : Filter α} (u : α → C(I, E)) (f : C(I, E))
    (U : Set E) (hU₀ : (0 : E) ∈ Interior U) (hUconv : Convex ℝ U)
    (h : ∀ᶠ n in l, ∀ x, gauge U (u n x - f x) < 1) :
    Tendsto u l (𝓝 f) := by
  sorry
