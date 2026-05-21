import Mathlib

lemma lp.eventually_bound_of_tendsto
    {ι σ : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} {l : Filter σ} {F : σ → lp E p} {f : lp E p}
    (h : Tendsto F l (𝓝 f)) :
    ∀ᶠ k in l, ‖F k‖ ≤ ‖f‖ + 1 := by
  sorry
