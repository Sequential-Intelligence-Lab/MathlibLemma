import Mathlib

open Filter Topology

/-- If a sequence is Cauchy and has a convergent subsequence, then the sequence converges
to the same limit. -/
lemma CauchySeq.tendsto_of_subseq_tendsto {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u)
    {φ : ℕ → ℕ} (hφ : StrictMono φ)
    {x : X} (hsub : Tendsto (fun n => u (φ n)) atTop (nhds x)) :
    Tendsto u atTop (nhds x) := by
  rw [Metric.tendsto_atTop] at hsub ⊢
  intro ε hε
  obtain ⟨N1, hN1⟩ := Metric.cauchySeq_iff.mp hc (ε / 2) (half_pos hε)
  obtain ⟨N2, hN2⟩ := hsub (ε / 2) (half_pos hε)
  use max N1 N2
  intro n hn
  calc dist (u n) x
    ≤ dist (u n) (u (φ n)) + dist (u (φ n)) x := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := by
      apply add_lt_add
      · apply hN1
        · exact le_of_max_le_left hn
        · trans n
          · exact StrictMono.le_apply hφ
          · exact le_of_max_le_left hn
      · apply hN2
        exact le_of_max_le_right hn
    _ = ε := add_halves ε
