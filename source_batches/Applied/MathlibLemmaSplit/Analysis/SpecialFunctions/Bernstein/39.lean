import Mathlib

-- 40. A lemma about dominated convergence in `C(I, E)` using supremum norm
lemma tendsto_supNorm_dominated
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : ℕ → C(I, E)) (g : C(I, E))
    (bound : ℝ) (hbound : 0 ≤ bound)
    (h : ∀ n x, ‖f n x - g x‖ ≤ bound)
    (hpoint : ∀ x, Tendsto (fun n => f n x) atTop (𝓝 (g x))) :
    Tendsto f atTop (𝓝 g) := by
  sorry
