import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.discard_lintegral_const {α : Type*}
    [MeasurableSpace α] {c : ℝ≥0∞} (a : α) :
    ∫⁻ x, (fun _ : Unit => c) x ∂Kernel.discard α a = c := by
  sorry
