import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Polynomial.algebraic_newtonMap
    {K : Type*} [Field K]
    (P : Polynomial K) {x : K}
    (hx : IsAlgebraic K x) :
    IsAlgebraic K (Polynomial.eval x P) := by
  have h_main : IsAlgebraic K (Polynomial.eval x P) := by
    -- Use the polynomial T - Polynomial.eval x P to show that Polynomial.eval x P is algebraic over K.
    have h : (Polynomial.X - Polynomial.C (Polynomial.eval x P) : Polynomial K) ≠ 0 := by
      intro h₁
      have h₂ := congr_arg (fun p => Polynomial.eval 0 p) h₁
      simp [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at h₂
      <;>
      (try contradiction) <;>
      (try simp_all [sub_eq_zero]) <;>
      (try norm_num at h₂ ⊢) <;>
      (try field_simp at h₂ ⊢) <;>
      (try ring_nf at h₂ ⊢) <;>
      (try linarith)
    -- Show that the polynomial T - Polynomial.eval x P has Polynomial.eval x P as a root.
    have h₁ : (Polynomial.X - Polynomial.C (Polynomial.eval x P) : Polynomial K).eval (Polynomial.eval x P) = 0 := by
      simp [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
    -- Use the above to conclude that Polynomial.eval x P is algebraic over K.
    refine' ⟨Polynomial.X - Polynomial.C (Polynomial.eval x P), h, _⟩
    exact h₁
  
  exact h_main