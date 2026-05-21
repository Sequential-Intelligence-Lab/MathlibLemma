import Mathlib

lemma lp.norm_tendsto_of_tendsto
    {ι σ : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} {l : Filter σ} {F : σ → lp E p} {f : lp E p}
    (h : Tendsto F l (𝓝 f)) :
    Tendsto (fun k => ‖F k‖) l (𝓝 ‖f‖) := by
  sorry
