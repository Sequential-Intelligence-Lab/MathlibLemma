import Mathlib

/-- For a measure-preserving map `f`, ergodicity of the `IterateMulAct` action
is equivalent to `f` being ergodic. (variant using `SMulInvariantMeasure`). -/
lemma ergodicSMul_iterateMulAct_iff_ergodic_of_measurePreserving
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    (hf_pres : MeasurePreserving f μ μ) :
    ErgodicSMul (IterateMulAct f) α μ ↔ Ergodic f μ := by
  sorry
