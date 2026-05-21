import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma comp_surjective (f : β → γ) (g : α → β)
    (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (fun x => f (g x)) := by
  have h_main : ∀ (y : γ), ∃ (x : α), (fun x => f (g x)) x = y := by
    intro y
    -- Step 1: Use surjectivity of f to find b : β such that f b = y
    have h₁ : ∃ (b : β), f b = y := hf y
    obtain ⟨b, hb⟩ := h₁
    -- Step 2: Use surjectivity of g to find a : α such that g a = b
    have h₂ : ∃ (a : α), g a = b := hg b
    obtain ⟨a, ha⟩ := h₂
    -- Step 3: Show that f (g a) = y
    refine' ⟨a, _⟩
    simp_all [Function.comp_apply]
    <;> aesop
  
  -- Step 4: Conclude surjectivity of f ∘ g
  exact h_main