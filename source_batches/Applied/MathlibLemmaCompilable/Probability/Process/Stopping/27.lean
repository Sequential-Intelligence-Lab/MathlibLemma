import Mathlib

universe u v w

-- 28. Stopped value with τ = ⊤ equals evaluation at arbitrary index a.e. if paths are eventually constant.
lemma stoppedValue_at_top_of_eventuallyConst
  {Ω : Type u} {ι : Type v} {β : Type w}
  {m : MeasurableSpace Ω} {μ : MeasureTheory.Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β)
  (hconst : ∀ᵐ ω ∂μ, ∀ i j, u i ω = u j ω) :
  MeasureTheory.stoppedValue u (fun _ => (⊤ : WithTop ι)) =ᵐ[μ]
    fun ω => u (Classical.arbitrary ι) ω := by
  sorry