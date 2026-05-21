import Mathlib

lemma Lp.edist_eq_eLpNorm_sub {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] (f g : MeasureTheory.Lp E p μ) :
    edist f g = MeasureTheory.eLpNorm (fun x => f x - g x) p μ := by
  sorry
