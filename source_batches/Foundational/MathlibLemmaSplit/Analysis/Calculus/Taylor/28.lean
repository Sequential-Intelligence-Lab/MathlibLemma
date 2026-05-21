import Mathlib

theorem taylorWithinEval_continuous
    {f : ℝ → E} {n : ℕ} {s : Set ℝ}
    (hs : UniqueDiffOn ℝ s) (hf : ContDiffOn ℝ n f s) :
    Continuous (fun t => taylorWithinEval f n s t) := by
  sorry
