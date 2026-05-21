import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open ProbabilityTheory
open MeasureTheory

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.comapRight_const {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : γ → β} (hf : MeasurableEmbedding f) (μ : Measure β) :
    Kernel.comapRight (Kernel.const α μ) hf =
      Kernel.const α (Measure.comap f μ) := by
  ext a
  have eq1 : Kernel.comapRight (Kernel.const α μ) hf a = (μ : Measure β).comap f := by
    simp [Kernel.comapRight, Kernel.const]
  have eq2 : Kernel.const α (Measure.comap f μ) a = (Measure.comap f μ : Measure γ) := by
    simp [Kernel.const]
  rw [eq1, eq2]
  all_goals
    try { 
      apply Measure.ext
      intro s hs
      all_goals
        try { 
          simp [Measure.comap_apply hf]
        }
    }