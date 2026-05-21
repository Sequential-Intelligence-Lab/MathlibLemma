import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.lintegral_piecewise_indicator {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β)
    (g : β → ℝ≥0∞) (a : α) :
    ∫⁻ b, g b ∂Kernel.piecewise hs κ η a =
      s.indicator (fun _ => ∫⁻ b, g b ∂κ a) a +
      sᶜ.indicator (fun _ => ∫⁻ b, g b ∂η a) a := by
  sorry
