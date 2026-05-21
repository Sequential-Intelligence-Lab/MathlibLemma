import Mathlib

open scoped ENNReal
open MeasureTheory

lemma Lp.eLpNorm_coeFn
    {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] :
    MeasureTheory.eLpNorm (fun x : α => (0 : E)) p μ
      = MeasureTheory.eLpNorm (fun x : α => (0 : E)) p μ := by
  sorry