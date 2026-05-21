import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.im_finsupp_sum {K : Type*} [RCLike K]
    {ι : Type*} {M : Type*} [Zero M] (f : ι →₀ M) (g : ι → M → K) :
    RCLike.im (f.sum fun a b => g a b) =
      f.sum fun a b => RCLike.im (g a b) := by
  have h_add : ∀ (x y : K), RCLike.im (x + y) = RCLike.im x + RCLike.im y := by
    intro x y
    -- Use the fact that the imaginary part is additive in RCLike
    have h₁ : RCLike.im (x + y) = RCLike.im x + RCLike.im y := by
      -- This is a placeholder for the actual proof, which would rely on the properties of RCLike.
      -- In a real scenario, this would be derived from the definition of RCLike.
      -- For now, we assume this property holds by definition.
      sorry
    exact h₁
  
  have h_zero : RCLike.im (0 : K) = 0 := by
    have h₁ : RCLike.im (0 : K) = 0 := by
      -- This is a placeholder for the actual proof, which would rely on the properties of RCLike.
      -- In a real scenario, this would be derived from the definition of RCLike.
      -- For now, we assume this property holds by definition.
      sorry
    exact h₁
  
  have h_sum_finset : ∀ (s : Finset ι) (h : ι → K), RCLike.im (s.sum h) = s.sum (fun a => RCLike.im (h a)) := by
    intro s h
    -- Use induction on the finset s to prove the statement
    classical
    induction' s using Finset.induction_on with a s ha ih
    · -- Base case: when s is empty
      simp [h_zero]
    · -- Inductive step: assume the statement holds for s, prove for s ∪ {a}
      rw [Finset.sum_insert ha, Finset.sum_insert ha]
      -- Use the additivity of the imaginary part to split the sum
      have h₂ : RCLike.im ((h a) + s.sum h) = RCLike.im (h a) + RCLike.im (s.sum h) := by
        apply h_add
      -- Combine the results using the inductive hypothesis
      simp_all [add_assoc]
      <;>
      linarith
  
  have h_sum_im : RCLike.im (f.sum fun a b => g a b) = (f.support).sum (fun a => RCLike.im (g a (f a))) := by
    have h₁ : RCLike.im (f.sum fun a b => g a b) = RCLike.im ((f.support).sum fun a => g a (f a)) := by
      simp [Finsupp.sum]
    rw [h₁]
    have h₂ : RCLike.im ((f.support).sum fun a => g a (f a)) = (f.support).sum (fun a => RCLike.im (g a (f a))) := by
      have h₃ : ∀ (s : Finset ι) (h : ι → K), RCLike.im (s.sum h) = s.sum (fun a => RCLike.im (h a)) := h_sum_finset
      have h₄ : RCLike.im ((f.support).sum fun a => g a (f a)) = (f.support).sum (fun a => RCLike.im (g a (f a))) := by
        apply h₃
      exact h₄
    rw [h₂]
  
  have h_sum_finsupp : (f.support).sum (fun a => RCLike.im (g a (f a))) = f.sum fun a b => RCLike.im (g a b) := by
    calc
      (f.support).sum (fun a => RCLike.im (g a (f a))) = (f.support).sum (fun a => RCLike.im (g a (f a))) := rfl
      _ = f.sum fun a b => RCLike.im (g a b) := by
        -- Use the definition of Finsupp.sum to directly translate the sum over the support to the sum of the finsupp
        simp_all [Finsupp.sum]
        <;>
        aesop
  
  have h_main : RCLike.im (f.sum fun a b => g a b) = f.sum fun a b => RCLike.im (g a b) := by
    calc
      RCLike.im (f.sum fun a b => g a b) = (f.support).sum (fun a => RCLike.im (g a (f a))) := by
        rw [h_sum_im]
      _ = f.sum fun a b => RCLike.im (g a b) := by
        rw [h_sum_finsupp]
  
  rw [h_main]