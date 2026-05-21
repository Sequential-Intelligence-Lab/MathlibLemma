import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.induction_strong {n : ℕ} {P : Fin n → Prop}
    (h0 : ∀ i : Fin n, (∀ j < i, P j) → P i)
    (hs : ∀ i, (∀ j < i, P j) → P i) :
    ∀ i, P i := by
  have h_main : ∀ (i : Fin n), P i := by
    classical
    -- Use well-founded induction on the order of Fin n
    have h₁ : ∀ (i : Fin n), P i := by
      refine' WellFounded.fix (IsWellFounded.wf : WellFounded ((· < ·) : Fin n → Fin n → Prop)) _
      intro i ih
      -- For each i, use the given property h0 to deduce P i
      have h₂ : (∀ (j : Fin n), j < i → P j) → P i := h0 i
      have h₃ : ∀ (j : Fin n), j < i → P j := by
        intro j hj
        -- Use the induction hypothesis
        have h₄ : P j := ih j hj
        exact h₄
      -- Deduce P i using h0
      exact h₂ h₃
    exact h₁
  
  intro i
  have h₁ : P i := h_main i
  exact h₁