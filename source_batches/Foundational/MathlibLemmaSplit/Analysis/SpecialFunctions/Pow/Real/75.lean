import Mathlib

lemma Real.rpow_integrable_of_bdd {α : Type*} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f g : α → ℝ}
    (hf : MeasureTheory.Integrable f μ)
    (hg : MeasureTheory.EssBounded g μ) :
    MeasureTheory.Integrable (fun x => f x ^ g x) μ := by
  sorry
