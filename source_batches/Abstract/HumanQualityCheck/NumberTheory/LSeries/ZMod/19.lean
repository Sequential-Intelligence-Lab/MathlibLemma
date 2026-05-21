import Mathlib
import Mathlib.Topology.MetricSpace.Bounded

/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LSeriesSummable_of_nonneg_real
    (f : ℕ → ℝ) (s : ℝ)
    (hf : ∀ n, 0 ≤ f n)
    (hs : 1 < s)
    (hdec : ∀ᶠ n in Filter.atTop, f (n + 1) ≤ f n)
    (hzero : Filter.Tendsto f Filter.atTop (nhds (0 : ℝ))) :
    LSeriesSummable (fun n ↦ (f n : ℂ)) (s : ℂ) := by
  have h_bd : Bornology.IsBounded (Set.range f) := Metric.isBounded_range_of_tendsto f hzero
  obtain ⟨C, hC⟩ := h_bd.exists_norm_le
  refine LSeriesSummable_of_bounded_of_one_lt_real (f := fun n ↦ (f n : ℂ)) (m := C)
    (fun n hn ↦ ?_) hs
  simpa using (hC (f n) (Set.mem_range_self n))
