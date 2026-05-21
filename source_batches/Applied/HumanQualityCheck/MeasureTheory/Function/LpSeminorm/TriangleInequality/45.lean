import Mathlib

open scoped BigOperators
open MeasureTheory

variable {α E ι : Type*}
variable [MeasurableSpace α]
variable (μ : Measure α)
variable [NormedAddCommGroup E]
variable [NormedSpace ℝ E]
variable [SigmaFinite μ]

/-! ### Scaling and linear maps with `eLpNorm` -/
lemma eLpNormEssSup_finset_sup_le
    {s : Finset ι} {f : ι → α → E} (hf : ∀ i, AEStronglyMeasurable (f i) μ):
    eLpNormEssSup (fun x => ∑ i ∈ s, f i x) μ
      ≤ ∑ i ∈ s, eLpNormEssSup (f i) μ := by
  classical
  refine Finset.induction_on s ?_ ?_
  · simp
    exact (Filter.EventuallyEq.of_eq (rfl : (fun x : α => (0 : E)) = 0))
  · intro a s ha hs
    let g : α → E := fun x => ∑ i ∈ s, f i x
    have hsum : (fun x => ∑ i ∈ insert a s, f i x) = fun x => f a x + g x := by
      funext x
      simp [g, Finset.sum_insert, ha]
    calc
      eLpNormEssSup (fun x => ∑ i ∈ insert a s, f i x) μ
          = eLpNormEssSup (fun x => f a x + g x) μ := by simp [hsum]
      _ ≤ eLpNormEssSup (f a) μ + eLpNormEssSup g μ := by
          simpa [Pi.add_apply] using (eLpNormEssSup_add_le (μ := μ) (f := f a) (g := g))
      _ ≤ eLpNormEssSup (f a) μ + ∑ i ∈ s, eLpNormEssSup (f i) μ := by
          exact add_le_add_left (by simpa [g] using hs) _
      _ = ∑ i ∈ insert a s, eLpNormEssSup (f i) μ := by
          simp [Finset.sum_insert, ha]

/-! ### Relations with Integrable and IntegrableOn -/
