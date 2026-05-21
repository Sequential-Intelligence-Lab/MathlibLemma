import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.orbit_image_eq_of_surjective
    [Group G] [Mul G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ (g : G) (a : α), f (g • a) = g • f a)
    (hsurj : Function.Surjective f) (a : α) :
    f '' MulAction.orbit G a = MulAction.orbit G (f a) := by
  have h_subset₁ : f '' MulAction.orbit G a ⊆ MulAction.orbit G (f a) := by
    intro y hy
    rcases hy with ⟨x, hx, rfl⟩
    -- We need to show that f(x) is in the orbit of f(a).
    -- Since x is in the orbit of a, there exists a g such that x = g • a.
    rcases hx with ⟨g, rfl⟩
    -- Now we have f(g • a) and need to show it is in the orbit of f(a).
    -- By the given property of f, f(g • a) = g • f(a).
    have h₁ : f (g • a) = g • f a := hf g a
    -- Since g • f(a) is in the orbit of f(a), we are done.
    rw [h₁]
    exact ⟨g, rfl⟩
  
  have h_subset₂ : MulAction.orbit G (f a) ⊆ f '' MulAction.orbit G a := by
    intro y hy
    -- Extract the element g such that y = g • f(a)
    rcases hy with ⟨g, rfl⟩
    -- Consider the element g • a in the orbit of a
    have h₁ : g • a ∈ MulAction.orbit G a := by
      exact ⟨g, rfl⟩
    -- Use the property of f to show that f(g • a) = g • f(a)
    have h₂ : f (g • a) = g • f a := hf g a
    -- Since f(g • a) = g • f(a), we can use g • a to show y is in the image of f
    refine' ⟨g • a, h₁, _⟩
    -- Simplify the expression to match the required form
    simp [h₂]
  
  have h_main : f '' MulAction.orbit G a = MulAction.orbit G (f a) := by
    apply Set.Subset.antisymm
    · exact h_subset₁
    · exact h_subset₂
  
  exact h_main