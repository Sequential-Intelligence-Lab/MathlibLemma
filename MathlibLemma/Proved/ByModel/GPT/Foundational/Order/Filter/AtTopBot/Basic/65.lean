import Mathlib

lemma Filter.mem_atBot_sets_iff_int {s : Set ℤ} :
    s ∈ (Filter.atBot : Filter ℤ) ↔ ∃ N, ∀ n ≤ N, n ∈ s := by
  -- Turn set membership into an "eventually" statement
  change (∀ᶠ n : ℤ in (Filter.atBot : Filter ℤ), n ∈ s) ↔ _
  -- Use the standard characterization of `eventually` at `atBot`
  simpa using
    (Filter.eventually_atBot (P := fun n : ℤ => n ∈ s))