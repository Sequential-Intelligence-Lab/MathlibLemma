
-/

/-! #### Measure / probability / truncation / integrability -/
lemma isLittleO_sum_range_of_abs_summable
    (u : ℕ → ℝ) (hs : Summable fun n => |u n|) :
    (fun n : ℕ => ∑ k ∈ Finset.range n, u k) =o[atTop] fun n : ℕ => (n : ℝ) := by
  sorry
