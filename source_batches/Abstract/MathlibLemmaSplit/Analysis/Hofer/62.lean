import Mathlib

/-- A real sequence with summable differences from a convergent sequence is convergent. -/
lemma tendsto_of_summable_diff_tendsto {u v : ℕ → ℝ} {x : ℝ}
    (hv : Tendsto v atTop (𝓝 x))
    (h : Summable (fun n => |u n - v n|)) :
    Tendsto u atTop (𝓝 x) := by
  sorry
