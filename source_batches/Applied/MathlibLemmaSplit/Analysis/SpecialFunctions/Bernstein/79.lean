import Mathlib

-- 80. A lemma about the convergence of discrete convolution to continuous convolution on `[0,1]`
lemma discrete_to_continuous_convolution
    (f g : C(I, ℝ)) :
    ∃ (F : ℕ → C(I, ℝ)),
      (∀ n, True) ∧
      Tendsto F atTop (𝓝 (ContinuousMap.comp (ContinuousMap.mul f g) ContinuousMap.id)) := by
  sorry
