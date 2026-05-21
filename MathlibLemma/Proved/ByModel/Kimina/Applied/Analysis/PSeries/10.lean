import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Nat.le_induction' (P : ℕ → Prop) (a : ℕ) (h1 : P a) (h2 : ∀ (n : ℕ), n ≥ a → P n → P (n + 1)) (n : ℕ) (hn : n ≥ a) : P n := by
  have h3 : ∀ (k : ℕ), P (a + k) := by
    intro k
    induction k with
    | zero =>
      simp [h1]
    | succ k ihk =>
      have h5 : a + (k + 1) = (a + k) + 1 := by ring
      rw [h5]
      apply h2
      · -- Show that (a + k) ≥ a
        omega
      · -- Show that P (a + k) holds
        exact ihk
  have h6 : ∃ (k : ℕ), n = a + k := by
    refine ⟨n - a, by omega⟩
  rcases h6 with ⟨k, hk⟩
  rw [show n = a + k by omega]
  exact h3 k


lemma SuccDiffBounded_of_ge_one {C : ℕ} {u : ℕ → ℕ}
    (h : ∀ n, 1 ≤ u (n + 2) - u (n + 1))
    (hC : ∀ n, u (n + 2) - u (n + 1) ≤ C * (u (n + 1) - u n)) :
    SuccDiffBounded C u := by
  intro n
  have h1 : u (n + 2) - u (n + 1) ≤ C * (u (n + 1) - u n) := hC n
  have h2 : C • (u (n + 1) - u n) = C * (u (n + 1) - u n) := by
    all_goals simp
  rw [h2]
  exact h1