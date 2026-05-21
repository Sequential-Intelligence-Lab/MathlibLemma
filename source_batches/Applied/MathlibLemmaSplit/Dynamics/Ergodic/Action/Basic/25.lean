import Mathlib

/-- For an ergodic action, any invariant σ-algebra is trivial modulo null sets. -/
lemma ergodicSMul_subsigmaInvariant_trivial
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {m' : MeasurableSpace α}
    (hm' : m' ≤ ‹MeasurableSpace α›)
    (h_inv : ∀ g : G, (MeasurableEmbedding fun x : α => g • x).comp_measurableSpace
        ≤ m') :
    (m' = ⊥ ∨ m' = ⊤) := by
  sorry
