import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Polynomial.newtonMap_eventually_periodic_finite_field
    {F : Type*} [Field F] [Finite F]
    (P : Polynomial F) (x : F) :
    ∃ m n, m < n ∧ P.newtonMap^[m] x = P.newtonMap^[n] x := by
  have h_main : ∃ (m n : ℕ), m < n ∧ P.newtonMap^[m] x = P.newtonMap^[n] x := by
    classical
    -- Since F is finite, the sequence of iterates must eventually repeat.
    have h : ¬Function.Injective (fun m : ℕ => P.newtonMap^[m] x) := by
      -- Prove that the function from ℕ to F is not injective because F is finite.
      intro h_injective
      -- If it were injective, then F would have an infinite subset, which is impossible.
      have h₁ : Infinite F := by
        let f : ℕ ↪ F := ⟨fun m => P.newtonMap^[m] x, h_injective⟩
        exact Infinite.of_injective f h_injective
      -- Contradiction arises as F is finite.
      exact not_infinite_iff_finite.mpr (by infer_instance) h₁
    -- Since the function is not injective, there exist m ≠ n such that P.newtonMap^[m] x = P.newtonMap^[n] x.
    have h₂ : ∃ (m n : ℕ), m ≠ n ∧ P.newtonMap^[m] x = P.newtonMap^[n] x := by
      by_contra! h₃
      -- If all pairs of distinct natural numbers have distinct iterates, then the function is injective.
      have h₄ : Function.Injective (fun m : ℕ => P.newtonMap^[m] x) := by
        intro m₁ m₂ h₄
        by_cases h₅ : m₁ = m₂
        · exact h₅
        · exfalso
          have h₆ := h₃ m₁ m₂ h₅
          simp_all
      -- Contradiction arises as the function is not injective.
      exact h h₄
    -- Obtain m and n such that m ≠ n and P.newtonMap^[m] x = P.newtonMap^[n] x.
    obtain ⟨m, n, h₃, h₄⟩ := h₂
    -- We can assume without loss of generality that m < n.
    cases' lt_or_gt_of_ne h₃ with h₅ h₅
    · -- Case m < n
      exact ⟨m, n, h₅, h₄⟩
    · -- Case m > n
      have h₆ : n < m := by
        omega
      exact ⟨n, m, h₆, by simp_all [eq_comm]⟩
  
  -- The main result follows directly from the existence of m < n with P.newtonMap^[m] x = P.newtonMap^[n] x.
  exact h_main