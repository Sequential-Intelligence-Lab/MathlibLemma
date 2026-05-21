import Mathlib

/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/

namespace MeasureTheory

-- 9. L¹-boundedness of stopped submartingale at bounded stopping time
theorem Submartingale.integrable_stoppedValue_of_bdd_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} (μ : Measure Ω)
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  let S := Finset.range (N + 1)
  apply Integrable.mono' (g := fun ω ↦ ∑ i ∈ S, ‖f i ω‖)
  · apply integrable_finset_sum
    intro i _
    exact (hf.integrable i).norm
  · apply Measurable.aestronglyMeasurable
    refine Measurable.mono ?_ hτ.measurableSpace_le le_rfl
    apply measurable_stoppedValue
    exact hf.adapted.progMeasurable_of_discrete
  · apply ae_of_all
    intro ω
    have h_ne_top : τ ω ≠ ⊤ := ne_top_of_le_ne_top WithTop.coe_ne_top (hbdd ω)
    lift τ ω to ℕ using h_ne_top with k hk
    simp only [stoppedValue, ← hk]
    apply Finset.single_le_sum (f := fun i ↦ ‖f i ω‖) (fun _ _ ↦ norm_nonneg _)
    specialize hbdd ω
    rw [← hk] at hbdd
    norm_cast at hbdd
    exact Finset.mem_range_succ_iff.mpr hbdd
end MeasureTheory
