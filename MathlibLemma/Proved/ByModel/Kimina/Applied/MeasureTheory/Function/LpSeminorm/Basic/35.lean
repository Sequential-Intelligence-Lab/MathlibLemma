import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open scoped ENNReal
open MeasureTheory

theorem eLpNorm_restrict_univ {α E} [MeasurableSpace α]
    [NormedAddCommGroup E] [MeasurableSpace E] [BorelSpace E]
    {μ : Measure α} {p : ℝ≥0∞} (f : α → E) :
    eLpNorm f p (μ.restrict Set.univ) = eLpNorm f p μ := by 
  have h : μ.restrict Set.univ = μ := by
    ext s hs
    simp [Set.inter_univ]
  rw [h]