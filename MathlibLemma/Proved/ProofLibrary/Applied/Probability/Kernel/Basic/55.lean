import Mathlib

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    ProbabilityTheory.Kernel α γ :=
  ProbabilityTheory.Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.piecewise_symm {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (s : Set α) (hs : MeasurableSet s)
    [DecidablePred (fun x => x ∈ s)]
    (κ η : ProbabilityTheory.Kernel α β) :
    ProbabilityTheory.Kernel.piecewise hs κ η =
      ProbabilityTheory.Kernel.piecewise hs.compl η κ := by
  classical
  -- extensionality on kernels: reduce to evaluation on measurable sets
  ext a t ht
  -- split on membership of a in s
  by_cases h : a ∈ s
  · -- on s, both piecewise kernels choose κ
    simp [ProbabilityTheory.Kernel.piecewise, hs, ht, h, Set.mem_compl]
  · -- on sᶜ, both piecewise kernels choose η
    simp [ProbabilityTheory.Kernel.piecewise, hs, ht, h, Set.mem_compl]
