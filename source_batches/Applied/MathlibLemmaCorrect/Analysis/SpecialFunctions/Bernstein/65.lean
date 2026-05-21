import Mathlib

-- 66. A lemma about sup norm convergence equivalent to uniform convergence on `I`
lemma tendsto_supNorm_iff_uniform
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : ℕ → C(I, E)) (g : C(I, E)) :
    Tendsto (fun n => ‖f n - g‖) atTop (𝓝 0) ↔
      Tendsto f atTop (𝓝 g) := by
  sorry
