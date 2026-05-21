import Mathlib

lemma Filter.mem_atTop_sets_iff_nat {s : Set ℕ} :
    s ∈ (Filter.atTop : Filter ℕ) ↔ ∃ N, ∀ n ≥ N, n ∈ s := by
  -- This is exactly `Filter.mem_atTop_sets_iff` specialized to `ℕ`.
  simpa using (Filter.mem_atTop_sets_iff (s := s) : 
    s ∈ (Filter.atTop : Filter ℕ) ↔ ∃ N, ∀ n ≥ N, n ∈ s)
