import Mathlib

open MeasureTheory

variable {α E : Type*}
variable {m : MeasurableSpace α}
variable {μ : Measure α}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ### Scaling and linear maps with eLpNorm -/

lemma integrableOn_of_MemLp_one
    {s : Set α} (hf : MemLp (s.indicator (fun x => (0 : E))) 1 μ) :
    IntegrableOn (fun x => (0 : E)) s μ := by
  sorry