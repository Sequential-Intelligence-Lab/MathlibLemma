import Mathlib

lemma lp.tendsto_iff_tendsto_finset
    {ι σ : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {l : Filter σ} {F : σ → lp E p} {f : lp E p} :
    Tendsto F l (𝓝 f) ↔
      (∀ s : Finset ι, Tendsto (fun k => (fun i => F k i) ∘ (Subtype.val : {i // i ∈ s} → ι)) l
        (𝓝 ((fun i => f i) ∘ (Subtype.val : {i // i ∈ s} → ι)))) := by
  sorry
