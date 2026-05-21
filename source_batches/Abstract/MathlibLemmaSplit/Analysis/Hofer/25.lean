import Mathlib

/-- If a function `u : ℕ → ℝ` tends to `+∞`, then there exists a monotone subsequence that also
tends to `+∞`. -/
lemma exists_subseq_mono_tendsto_atTop {u : ℕ → ℝ}
    (hu : Tendsto u atTop atTop) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (Monotone fun n => u (φ n)) ∧ Tendsto (fun n => u (φ n)) atTop atTop := by
  sorry
