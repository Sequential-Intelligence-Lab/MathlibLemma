import Mathlib

lemma Memℓp_ae_eq_of_sub_mem {α : Type*} {E : α → Type*} [MeasurableSpace α]
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} {μ : Measure α}
    {f g : ∀ i, E i} (hfg : (fun i => f i - g i) =ᵐ[μ] 0) (hf : Memℓp f p) :
    Memℓp g p := by
  sorry
