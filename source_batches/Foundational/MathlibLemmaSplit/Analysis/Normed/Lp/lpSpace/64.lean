import Mathlib

lemma lp.bound_of_tendsto_const
    {ι : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} {F : ℕ → lp E p} {C : ℝ}
    (hC : ∀ n, ‖F n‖ ≤ C) {f : lp E p}
    (hf : Tendsto F atTop (𝓝 f)) :
    ‖f‖ ≤ C := by
  sorry
