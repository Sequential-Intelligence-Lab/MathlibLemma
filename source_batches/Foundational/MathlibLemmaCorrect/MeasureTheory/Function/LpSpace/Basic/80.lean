import Mathlib

lemma Lp.star_mem {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R]
    (f : MeasureTheory.Lp R p μ) :
    MeasureTheory.Lp.star f =
      ⟨star (f : α →ₘ[μ] R), by
        simpa [MeasureTheory.Lp.mem_Lp_iff_eLpNorm_lt_top] using
          MeasureTheory.Lp.eLpNorm_lt_top f⟩ := by
  sorry
