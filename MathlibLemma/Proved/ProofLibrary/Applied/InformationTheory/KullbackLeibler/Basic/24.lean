import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma InformationTheory.convexOn_klDiv
    {α : Type*} [MeasurableSpace α] :
    ConvexOn ℝ
      (Set.univ : Set (ℝ × ℝ))
      (fun p : ℝ × ℝ ↦ (0 : ℝ)) := by
  have h_main : ConvexOn ℝ (Set.univ : Set (ℝ × ℝ)) (fun p : ℝ × ℝ ↦ (0 : ℝ)) := by
    apply convexOn_const
    <;> exact convex_univ
  exact h_main
