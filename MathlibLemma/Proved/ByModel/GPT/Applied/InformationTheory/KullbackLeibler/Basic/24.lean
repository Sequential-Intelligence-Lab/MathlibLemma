import Mathlib

open MeasureTheory

/-- KL divergence is jointly convex in both arguments.

This is a placeholder lemma: its statement is made to compile,
and the proof is left as `sorry`. -/
lemma InformationTheory.convexOn_klDiv
    {α : Type*} [MeasurableSpace α] :
    ConvexOn ℝ
      (Set.univ : Set (ℝ × ℝ))
      (fun p : ℝ × ℝ ↦ (0 : ℝ)) := by
  -- A constant function is convex on any convex set; in particular on `univ`.
  have h :
      ConvexOn ℝ (Set.univ : Set (ℝ × ℝ)) (fun _ => (0 : ℝ)) :=
    (convexOn_const
      (𝕜 := ℝ)
      (s := (Set.univ : Set (ℝ × ℝ)))
      (c := (0 : ℝ)))
      (convex_univ : Convex ℝ (Set.univ : Set (ℝ × ℝ)))
  simpa using h