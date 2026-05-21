import Mathlib

/-- Ergodicity of the `IterateMulAct` action implies that every measurable
forward-invariant set for `f` has null or full measure. -/
lemma ergodicSMul_iterateMulAct_forward_invariant_null_or_full
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    (h_erg : ErgodicSMul (IterateMulAct f) α μ)
    {s : Set α} (hs_meas : MeasurableSet s)
    (h_forw : f ⁻¹' s ⊆ s) :
    μ s = 0 ∨ μ s = μ univ := by
  sorry
