import Mathlib

/-- If a `ℤ`-action by iterations of `f` is ergodic, then so is the `ℕ`-action
by forward iterations. -/
lemma ergodicSMul_nat_of_int
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    [ErgodicSMul ℤ α μ] [Mul α] :
    ErgodicSMul ℕ α μ := by
  sorry
