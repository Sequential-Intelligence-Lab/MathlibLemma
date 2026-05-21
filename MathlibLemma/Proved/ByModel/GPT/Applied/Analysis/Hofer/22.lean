import Mathlib

/-- If `f : ℝ → ℝ` is continuous and bounded on every compact set, then it is locally bounded. -/
lemma Continuous.locally_bounded_of_bounded_on_compacts
    {f : ℝ → ℝ} (hf : Continuous f)
    (hK : ∀ K : Set ℝ, IsCompact K → ∃ M, ∀ x ∈ K, |f x| ≤ M) :
    ∀ x, ∃ r > 0, ∃ M, ∀ y, |y - x| ≤ r → |f y| ≤ M := by
  intro x
  -- The closed ball around `x` with radius 1 is compact in ℝ
  have hcomp : IsCompact (Metric.closedBall x (1 : ℝ)) := by
    simpa using (isCompact_closedBall (x) (1 : ℝ))
  -- Apply the hypothesis to get a bound `M` on this compact set
  obtain ⟨M, hM⟩ := hK (Metric.closedBall x 1) hcomp
  -- Take radius r = 1
  refine ⟨(1 : ℝ), ?_, M, ?_⟩
  · -- Show that 1 > 0
    simpa using (zero_lt_one : (0 : ℝ) < (1 : ℝ))
  · -- Show that if |y - x| ≤ 1, then |f y| ≤ M
    intro y hy
    -- Turn the condition |y - x| ≤ 1 into membership in the closed ball
    have hdist : dist y x ≤ (1 : ℝ) := by
      simpa [Real.dist_eq, abs_sub_comm] using hy
    have hy' : y ∈ Metric.closedBall x 1 := by
      simpa [Metric.mem_closedBall] using hdist
    -- Apply the bound on the compact set
    exact hM y hy'