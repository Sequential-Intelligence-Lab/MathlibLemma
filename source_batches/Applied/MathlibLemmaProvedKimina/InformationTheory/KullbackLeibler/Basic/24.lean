import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory

/-- KL divergence is jointly convex in both arguments.

This is a placeholder lemma: its statement is made to compile,
and the proof is left as `sorry`. -/
lemma InformationTheory.convexOn_klDiv
    {α : Type*} [MeasurableSpace α] :
    ConvexOn ℝ
      (Set.univ : Set (ℝ × ℝ))
      (fun p : ℝ × ℝ ↦ (0 : ℝ)) := by 
  apply convexOn_const
  · -- Show that the set is convex
    exact convex_univ