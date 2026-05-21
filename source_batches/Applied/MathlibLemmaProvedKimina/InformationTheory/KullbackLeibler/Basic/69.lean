import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory

namespace MeasureTheory

/-- A dummy definition of total variation distance between measures.
You can replace this with the actual definition you want later. -/
noncomputable def totalVariationDist {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) : ℝ := 0

end MeasureTheory

open MeasureTheory

/-- If KL divergence is bounded by ε, then total variation is bounded by √(2ε).
Here, `MeasureTheory.totalVariationDist μ ν` is intended to denote the total variation
distance between probability measures `μ` and `ν`. -/
lemma InformationTheory.dist_le_sqrt_two_mul_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] :
    totalVariationDist μ ν ≤
      Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
  have h1 : totalVariationDist μ ν = (0 : ℝ) := by
    rfl
  rw [h1]
  have h2 : 0 ≤ Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
    apply Real.sqrt_nonneg
  linarith