import Mathlib

/-- If `μ` and `ν` are equivalent measures and the action is ergodic for `μ`,
then it is ergodic for `ν`. -/
lemma ergodicSMul_of_measure_equiv
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ ν : Measure α) [ErgodicSMul G α μ]
    (h_equiv : μ ≪≫ ν) :
    ErgodicSMul G α ν := by
  sorry
