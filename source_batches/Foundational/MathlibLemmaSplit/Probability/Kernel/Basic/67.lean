import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_comp_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ₀ κ₁ : Kernel Bool α) (η : Kernel α β) :
    Kernel.comp (Kernel.boolKernel (κ₀ false) (κ₀ true)) η =
      Kernel.boolKernel (Kernel.comp (Kernel.const Bool (κ₀ false)) η ()
        ) (Kernel.comp (Kernel.const Bool (κ₀ true)) η ()) := by
  sorry
