import Mathlib

lemma Memℓp_congr_ae {α : Type*} {E : α → Type*} [MeasurableSpace α]
    [∀ i, NormedAddCommGroup (E i)] {μ : Measure α} {p : ℝ≥0∞}
    {f g : ∀ i, E i} (hfg : (fun i => f i) =ᵐ[μ] fun i => g i) :
    Memℓp f p → Memℓp g p := by
  sorry
